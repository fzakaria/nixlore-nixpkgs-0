From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Mon, 11 Aug 2025 16:14:00 +0000
Message-ID: <430436.c3175672677@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3175672677
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, once we do get some common nix file for etcd builds, we can hopefully just do:
```nix
# in pkgs/by-name/etcd_some_non_default_version/package.nix
{ etcd }: etcd.overrideAttrs {
  version = "x.y.z";
  src = ...;
  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAA=";
}
```

Though as of 3.5 we have 4 vendor hashes... sigh... But that's indeed out of scope...
