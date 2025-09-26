From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: unnecessary dependency on swaybg
Date: Fri, 26 Sep 2025 19:41:23 +0000
Message-ID: <446378.c3340228484@nixpkgs.nixlore.dev>
In-Reply-To: <446378@nixpkgs.nixlore.dev>
References: <446378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446378#issuecomment-3340228484
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, you can configure Sway to _not_ run `swaybg` by setting `swaybg_command` in your Sway configuration. That's realistically the best solution that we can provide.

The problem here is mainly just that Sway _expects_ `swaybg` to be accessible by default. We strive to uphold this in Nixpkgs by [patching](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/sw/sway-unwrapped/fix-paths.patch) the path to the `swaybg` binary, so that Sway can correctly work. I could see an argument being made for moving it out of the derivation and into the NixOS module, but that won't solve your problem, since Sway will still just execute `swaybg` all the same.
