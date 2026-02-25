From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Wed, 25 Feb 2026 17:50:16 +0000
Message-ID: <466611.rc2854494371@nixpkgs.nixlore.dev>
In-Reply-To: <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2854494371
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix

```suggestion
postPatch = let
  deps = builtins.fromJSON (builtins.readFile ./deps.json);
  findArchive = prefix: builtins.head (filter (lib.hasPrefix prefix) (lib.attrNames deps."https://github.com/processing"));
in ''
  substituteInPlace app/build.gradle.kts \
    --replace-fail "https://github.com/processing/processing-examples/archive/refs/heads/main.zip" "https://github.com/processing/${findArchive "processing-examples/archive/"}.zip"
    --replace-fail "https://github.com/processing/processing-website/archive/refs/heads/main.zip" "https://github.com/processing/${findArchive "processing-website/archive/"}.zip"
'';
```

might need tweaking, but i'd think you can generate this patch from deps.json and treat that as the source of truth.
