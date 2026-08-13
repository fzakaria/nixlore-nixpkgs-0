From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 13 Aug 2026 11:12:56 +0000
Message-ID: <542702.c5279663702@nixpkgs.nixlore.dev>
In-Reply-To: <542702@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#issuecomment-5279663702
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as REPL, as shebang:
```wl
#!/usr/bin/env nix-shell
(*
#! nix-shell -p woxi -i woxi
#! nix-shell -I nixpkgs=https://github.com/ad-si/nixpkgs/archive/woxi-init.tar.gz
*)

RandomInteger[{1, 9}, 5] // Map[#^2&] // Map[Print]
```
and in Nix sandbox (note the use of `RandomInteger` in this example makes it unreproducible!):
```nix
{ system ? builtins.currentSystem
, pkgs ? import (builtins.fetchTarball "https://github.com/ad-si/nixpkgs/archive/woxi-init.tar.gz") { inherit system; }
, runCommand ? pkgs.runCommandLocal
, writeText ? pkgs.writeText
, woxi ? pkgs.woxi
}:
let script = writeText "script.wls" ''
	RandomInteger[{1, 9}, 5] // Map[#^2&] // Map[Print]
''; in
runCommand "result" {
	nativeBuildInputs = [ woxi ];
	env.scriptFile = script;
} ''woxi run "$scriptFile" >"$out"''
```
edit: The version that was merged works all the same. Thank you!
