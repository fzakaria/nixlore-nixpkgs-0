From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: avoid linux-headers in closure
Date: Wed, 17 Jun 2026 09:01:00 +0000
Message-ID: <532581.rc3426860840@nixpkgs.nixlore.dev>
In-Reply-To: <532581.patch.3f7ceac10f9c@nixpkgs.nixlore.dev>
References: <532581@nixpkgs.nixlore.dev> <532581.patch.3f7ceac10f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532581#discussion_r3426860840
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix

This also outdated now as `unsecvars` is not implicitly passed through `callPackage`, which (along with the final generated wrappers not being exposed anywhere in the module) made this very hard to debug...

Might be nice to follow up by either putting some `mkWrapperPrograms` output in an internal option that can be read back, or just making the `unsecvars` that are constantly passed from the module a default in the expression itself
