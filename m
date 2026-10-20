From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Tue, 20 Oct 2026 14:43:20 +0000
Message-ID: <569846.rc4326318167@nixpkgs.nixlore.dev>
In-Reply-To: <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.patch.d51d7bb61b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4326318167
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix

Currently,  the same cargo workspace is downloaded 9 times. Instead, add something like:
```
fluxerCargoDeps = rustPlatform.fetchCargoVendor {
    name = "fluxer-${fluxerHashes.version}";
    src = fetchFromGitHub {
      owner = "fluxerapp";
      repo = "fluxer";
      inherit (fluxerHashes) rev hash;
    };
    hash = fluxerHashes.cargo.hash;
  };
```

here and pass it to all the relevant packages.
