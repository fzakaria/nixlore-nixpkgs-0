From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Sat, 25 Jul 2026 00:13:44 +0000
Message-ID: <530138.rc3648860453@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3648860453
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

is there a reason for the unstable version syntax?

Proton seems to use for example 0.5.0 publicly (or currently 0.6.0)

Also since they provide tags it seem like less work to use them for the fetch:

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "proton-drive-cli";
  version = "0.5.0";

  strictDeps = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "ProtonDriveApps";
    repo = "sdk";
    tag = "cli/v${finalAttrs.version}";
    hash = "sha256-r22eAKN/M4aUPaLzFNoOUg067LPDTB+/huuQALhiUEk=";
  };
```
