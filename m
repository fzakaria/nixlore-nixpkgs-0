From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Thu, 09 Apr 2026 00:19:16 +0000
Message-ID: <507480.c4210569780@nixpkgs.nixlore.dev>
In-Reply-To: <507480@nixpkgs.nixlore.dev>
References: <507480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507480#issuecomment-4210569780
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest it does not really make sense to fix this at the level of packaging an Electron app, but KDE users should set this environment variable so that any Electron app can work properly. Or, we can add the environment variable optionally like the `WAYLAND_DISPLAY`-related wrapper options used by every Electron app on nixpkgs, but I am not aware of an environment variable that can indicate which value `ELECTRON_TRASH` should use. If there is one, then we need to establish the convention and advise every Electron app in nixpkgs to add `ELECTRON_TRASH` to the wrapper options. By the way, we really should have included the wrapper options right in the Electron package instead of in every Electron app, just like what we did with Chromium. Having this Wayland wrapper option when packaging every Electron app is so ugly (though I was told this was no longer necessary for Electron >= 38).
