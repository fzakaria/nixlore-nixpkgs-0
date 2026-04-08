From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 18:09:39 +0000
Message-ID: <506700.rc3053267895@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053267895
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

Attributes like `__extraName` doesn't seem to be correctly handled.

Here is the typical way of passing arguments:
1. Define the default values in the set pattern.
2. Pass variables with `inherit`.
   1. Inherit directly to pass it directly.
   2. Inherit under `passthru` to pass under `passthru`.
   3. Not inheriting it if we don't want it to pass.
3. Reference the overridden attribute values with `finalAttrs.<attribute name>` or `finalAttrs.passthru.<attribute name>`.
