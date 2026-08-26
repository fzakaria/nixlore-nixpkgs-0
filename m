From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Wed, 26 Aug 2026 14:59:55 +0000
Message-ID: <537188.c5427221744@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-5427221744
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethancedwards8 the problem there is 
```
nix-repl> lib.attrNames nixpkgs-review.override.__functionArgs
[
  "bubblewrap"
  "cacert"
  "delta"
  "fetchFromGitHub"
  "git"
  "glow"
  "installShellFiles"
  "lib"
  "nix"
  "nix-eval-jobs"
  "nix-output-monitor"
  "python3Packages"
  "versionCheckHook"
  "withAutocomplete"
  "withDelta"
  "withGlow"
  "withNom"
  "withSandboxSupport"
]

nix-repl> lib.attrNames nixpkgs-reviewFull.override.__functionArgs
[
  "nixpkgs-review"
  "stdenv"
]
```
