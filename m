From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: support wlr by default
Date: Thu, 21 Aug 2025 15:02:49 +0000
Message-ID: <435571.rc2291352615@nixpkgs.nixlore.dev>
In-Reply-To: <435571.patch.dad697403590@nixpkgs.nixlore.dev>
References: <435571@nixpkgs.nixlore.dev> <435571.patch.dad697403590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435571#discussion_r2291352615
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix

On v13 onwards, there shouldn't be a difference in build times for X/Wayland users. Wayland clipboard is passed to be enabled by default, as seen below. 
https://github.com/NixOS/nixpkgs/blob/dad69740359002e6e492663cef08b6c86d8020b5/pkgs/by-name/fl/flameshot/package.nix#L36
`enableWlrSupport` is used as a check at wrapping to pass grim. You're correct, however, that `enableWlrSupport` should also be set to true on Linux by default. I will include this change in #435558 along with the version bump. Thanks!
