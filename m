From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-with-extensions: Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac)
Date: Fri, 06 Feb 2026 17:17:08 +0000
Message-ID: <487538.c3861657362@nixpkgs.nixlore.dev>
In-Reply-To: <487538@nixpkgs.nixlore.dev>
References: <487538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487538#issuecomment-3861657362
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up: The version that is downloaded at https://github.com/NixOS/nixpkgs/blob/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/pkgs/applications/editors/vscode/vscode.nix#L68 for aarch64-darwin is indeed aarch64 and does not have the "Open with Rosetta" bit set. There is no way to set or unset this programmatically. So that bit is getting set by the Finder when installed on a Mac.

From [Apple Support](https://support.apple.com/en-us/102527#):
> Some universal apps (apps that don't need Rosetta) include the setting “Open using Rosetta.” This setting enables a universal app such as a web browser to use plug-ins, extensions, or other add-ons that do need Rosetta, because they haven't been updated to support Apple silicon. If a universal app doesn't recognize an add-on that you installed for the app, you can quit the app, select this setting, and try again.

When I run "Get Info" on our version, it doesn't show an architecture, just "Application". So the Finder is playing it safe and applying the "Open with Rosetta" bit as per above.

The fix is to unset this by hand in the "Get Info" box.
