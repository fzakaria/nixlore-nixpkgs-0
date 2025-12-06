From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Sat, 06 Dec 2025 16:45:31 +0000
Message-ID: <440951.c3620680864@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3620680864
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also using the appimage one, however i encountered that the appimage demands en_GB locale to be set and i was unable to change it by setting any of the locale envvars in profile. the following snippet worked for me (after logout/login)

I too ran into this issue launching the app image (updated to the latest version at time of writing). It happens if you first run the (current) nixpkgs version and then try to launch the appimage.

Turns out `~/.config/BambuStudio/BambuStudio.conf` contained a `language` key set to `en` in my case - which is interpreted as `en_GB`. Either change it to `en_US` or delete all of `~/.config/BambuStudio` to fix it.
