From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Mon, 28 Sep 2026 10:30:34 +0000
Message-ID: <567404.c5868155407@nixpkgs.nixlore.dev>
In-Reply-To: <567404@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#issuecomment-5868155407
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you allowed to create packages that contain `.override` in the contributing doc? I thought it was only all-packages only.

As far as I know, yes! There's a prohibition on new uses of `overrideAttrs`, but there are plenty of places using `override` in by-name, and I don't think there's any reason to avoid it in future.

The issue with `overrideAttrs` is that it's fragile and difficult for package maintainers to predict. `override` uses the function interface provided by the package maintainers, and the toggles being used here are provided explicitly for the purpose of enabling / disabling these features.
