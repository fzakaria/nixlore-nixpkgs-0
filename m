From: "hunterwilkins2" <hunterwilkins2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] metube: init at 2026.04.09
Date: Mon, 05 Oct 2026 00:19:45 +0000
Message-ID: <508774.c5985985772@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774#issuecomment-5985985772
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works nicely!
> 
> I tested the package without rebasing/updating, so with yt-dlp version `2026.03.17`, which is unable to download from YouTube. But other sources work, so I assume this is only due to the old nixpkgs/yt-dlp. I can retry with later deps if needed.
> 
> I had to create the downloads folder manually when not using the default `/var/lib/metube`, but the systemd.tmpfiles looks fine, so I guess it was some issue with permissions on my side.

After rebasing, it now uses yt-dlp version `2026.08.19` and I was able able to download from YouTube. 

I'm not sure why you needed to manually create the downloads folder. I set ` services.metube.settings.DOWNLOAD_DIR = "/downloads";` and ` services.metube.settings.DOWNLOAD_DIR = "/var/lib/metube";` and both directories were created and I was able to download to them. I updated the nixos tests to check for the systemd state directory and download directory are created and have the correct permissions.
