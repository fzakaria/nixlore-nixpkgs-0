From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] garage_1: mark as eol, nixos/garage: improve and fix option descriptions
Date: Mon, 09 Nov 2026 11:42:26 +0000
Message-ID: <582016.rc4512327769@nixpkgs.nixlore.dev>
In-Reply-To: <582016.patch.47882b37792a@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev> <582016.patch.47882b37792a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016#discussion_r4512327769
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix

```suggestion
        tests = lib.optional (!eol) nixosTests."garage_${lib.versions.major version}";
```

@trofi you're right. We need something like this. Otherwise it tries to construct the testname for the remove garage_1 test. But i removed that one because it would fail anyway due to beeing marked with knownVulnerabilities.
