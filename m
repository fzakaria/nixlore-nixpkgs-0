From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Thu, 13 Aug 2026 07:38:16 +0000
Message-ID: <551820.rc3773351972@nixpkgs.nixlore.dev>
In-Reply-To: <551820.patch.1a42017c897a@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.patch.1a42017c897a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3773351972
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch b/pkgs/by-name/pr/prettier/load-plugins-from-nixpkgs.patch
> @@ -0,0 +1,32 @@
> [...]
> ++        }
> ++      };
> ++      const nppp = process.env.NIXPKGS_PRETTIER_PLUGINS_PATH;
> ++      if (nppp && isDirectory(nppp)) {
> ++        return importFromDirectory(name, nppp);
> ++      }
> ++    } catch {
> ++      // nothing

I don't feel comfortable ignoring _all_ other errors unconditionally. We should handle any errors we expect, and let other errors pass through.
