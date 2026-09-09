From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bbedit: 15.5.5 -> 16.0.3"
Date: Wed, 09 Sep 2026 09:12:23 +0000
Message-ID: <561539.c5599402200@nixpkgs.nixlore.dev>
In-Reply-To: <561539@nixpkgs.nixlore.dev>
References: <561539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561539#issuecomment-5599402200
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a fix for this right now.

The issue is caused by 7zz unpacking APFS alternate data streams (*:com.apple.provenance) as regular files into the app bundle, which invalidates the CodeResources seal and trips the modified app alert.

Stripping those stray files restores the original vendor signature cleanly.

Checked sign

`runner@sj9er6pe5agfg nixpkgs % codesign -dvv result/Applications/BBEdit.app
Executable=/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/MacOS/BBEdit
Identifier=com.barebones.bbedit
Format=app bundle with Mach-O universal (x86_64 arm64)
CodeDirectory v=20500 size=26752 flags=0x10000(runtime) hashes=825+7 location=embedded
Signature size=9069
Authority=Developer ID Application: Bare Bones Software, Inc. (W52GZAXT98)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
Timestamp=Aug 24, 2026 at 3:50:25 PM
Info.plist entries=59
TeamIdentifier=W52GZAXT98
Runtime Version=26.5.0
Sealed Resources version=2 rules=13 files=752
Internal requirements count=1 size=212
runner@sj9er6pe5agfg nixpkgs % codesign -vv result/Applications/BBEdit.app
result/Applications/BBEdit.app: valid on disk
result/Applications/BBEdit.app: satisfies its Designated Requirement
runner@sj9er6pe5agfg nixpkgs % codesign -vvv --deep --strict result/Applications/BBEdit.app
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TextSearchString.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TextSearchString.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TOML.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/PBXProject.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TOML.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Go.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/PBXProject.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Solidity.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Go.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Solidity.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/VHDL.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/VHDL.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lua.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lua.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lasso.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lasso.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/SandboxProfile.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/SandboxProfile.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lisp.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/R.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Lisp.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Markdown.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/R.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Ruby.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Ruby.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Ini.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Ini.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Swift.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Setext.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Swift.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Setext.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Markdown.bblm/Contents/Helpers/cmark
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Markdown.bblm/Contents/Helpers/cmark
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Markdown.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/UnixShellScript.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Java.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/UnixShellScript.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Java.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Textile.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Textile.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Python.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Python.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Rust.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TeX.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Rust.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/TeX.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Strings.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/Strings.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/ManPage.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/CSS.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/CSS.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/JavaScript.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/JavaScript.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/ManPage.bblm/Contents/Helpers/cat2html
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/ManPage.bblm/Contents/Helpers/cat2html
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/ManPage.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/PDF.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/PDF.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/YAML.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/USDA.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/YAML.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/VerilogHDL.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/USDA.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/VerilogHDL.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/SQL.bblm
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/PlugIns/Language Modules/SQL.bblm
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBLSPInterfaceService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBLSPInterfaceService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBScriptRunnerXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBScriptRunnerXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBTerminalXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBTerminalXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/CrashReporterXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBOpenWithFinderXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBOpenWithFinderXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/CrashReporterXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc/Contents/MacOS/sudoaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc/Contents/MacOS/sudoaskpass-helper
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellWorksheetXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBLetsMoveXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBLetsMoveXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBCondaInterfaceService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBCondaInterfaceService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBEditSFTPClientXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/GitIgnoreXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBPreviewXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/GitIgnoreXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBPreviewXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc/Contents/MacOS/sudoaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc/Contents/MacOS/sudoaskpass-helper
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBShellCommandXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBEditSFTPClientXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBEditSFTPClientXPCService.xpc/Contents/MacOS/sshaskpass-helper
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/XPCServices/BBEditSFTPClientXPCService.xpc
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbresults
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbresults
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bouncer
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bouncer
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbfind
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbfind
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/Titlecase.framework/Versions/Current/.
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/Titlecase.framework/Versions/Current/.
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/UpdateKit.framework/Versions/Current/.
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/CandiedYams.framework/Versions/Current/.
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/CandiedYams.framework/Versions/Current/.
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbdiff
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbdiff
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbedit_tool
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Helpers/bbedit_tool
--prepared:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/UpdateKit.framework/Versions/Current/XPCServices/SoftwareUpdateXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/UpdateKit.framework/Versions/Current/XPCServices/SoftwareUpdateXPCService.xpc
--validated:/nix/store/qdix4as3bml9knlsch0qgg2lwkpj5wp6-bbedit-16.0.3/Applications/BBEdit.app/Contents/Frameworks/UpdateKit.framework/Versions/Current/.
result/Applications/BBEdit.app: valid on disk
result/Applications/BBEdit.app: satisfies its Designated Requirement`
```
runner@sj9er6pe5agfg nixpkgs % spctl --assess --type execute -vvv result/Applications/BBEdit.app
result/Applications/BBEdit.app: accepted
source=Notarized Developer ID
origin=Developer ID Application: Bare Bones Software, Inc. (W52GZAXT98)
```
Tested in Golden Gate in VM:
https://github.com/user-attachments/assets/c3c53610-a645-45db-bdd1-fa95e2d808d0
