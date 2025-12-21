From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidraninja-ghidra-scripts: add useSwift overridable boolean
Date: Sun, 21 Dec 2025 21:03:36 +0000
Message-ID: <461604.rc2638107010@nixpkgs.nixlore.dev>
In-Reply-To: <461604.patch.a4314b207997@nixpkgs.nixlore.dev>
References: <461604@nixpkgs.nixlore.dev> <461604.patch.a4314b207997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461604#discussion_r2638107010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
> @@ -21,10 +22,19 @@ buildGhidraScripts {
> [...]
>      substituteInPlace yara.py --replace-fail 'subprocess.check_output(["yara"' 'subprocess.check_output(["${yara}/bin/yara"'
>      substituteInPlace YaraSearch.py --replace-fail '"yara "' '"${yara}/bin/yara "'
> -  '';
> +  ''
> +  + (
> +    if useSwift then
> +      ''
> +        substituteInPlace swift_demangler.py --replace-fail '"swift"' '"${swift}/bin/swift"'

```suggestion
        substituteInPlace swift_demangler.py --replace-fail '"swift"' '"${lib.getExe swift}"'
```
