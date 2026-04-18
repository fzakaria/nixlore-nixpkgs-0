From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sat, 18 Apr 2026 18:51:43 +0000
Message-ID: <495515.rc3105659499@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc3069715695@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc3069715695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r3105659499
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pname = "cronet-go";
> +  version = "147.0.7727.49-1-unstable-2026-04-10";
> +
> +  # nixpkgs-update: no auto update
> +  src = fetchFromGitHub {
> +    owner = "SagerNet";
> +    repo = "cronet-go";
> +    rev = "335e5bef5d88fc4474c9a70b865561f45a67de83";

It's highly unlikely that normal chromium vulnerabilities even apply to naiveproxy. It doesn't do usual browser stuff like executing JS or parsing media (which is where all the bugs usually are anyway). Its main job is just faking chromium's client hello and http/2 traffic, so it only uses 0.3% of the browser code.

We don't really need to panic-update it constantly like a real browser (that's used for opening random sites). It just connects to a specific hobbyist proxy. Yeah, we still need to update it occasionally so the tls/http2 network stack doesn't fall behind too much, but imo you're exaggerating the threat here.

Also it's a bad idea to mix dev and stable branch components. There's a big chance of weird bugs or crashes, and we really shouldn't spam the upstream repo with purely nix-specific stuff.
