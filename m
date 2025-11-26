From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing runtime geo deps
Date: Wed, 26 Nov 2025 11:25:51 +0000
Message-ID: <464007.c3580866227@nixpkgs.nixlore.dev>
In-Reply-To: <464007@nixpkgs.nixlore.dev>
References: <464007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464007#issuecomment-3580866227
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't reproduce. Also [nominatim.gnome.org](https://nominatim.gnome.org) returns `403 Forbidden` for me too.

Does it show different result on different points on the map for you with this PR? I so far reached a conclusion that it always return the GeoIP of my proxy's IP (which isn't really right though since it's hosted not in Switherland...). So if you were checking only points in your country, you may not notice the issue.

I guess it might be related to https://gitlab.gnome.org/Infrastructure/Infrastructure/-/issues/2097 and https://github.com/openstreetmap/chef/issues/807, in the latter issue they say "We should be no longer hitting /reverse at all" which could mean they don't do real requests with the specified coordinates to the real Nominatim instance anymore but always return the GeoIP info of the IP request comes from :see_no_evil: 

In which case I believe it's better to not specify geocode-glib so tdesktop falls back to direct mapbox HTTP requests...
