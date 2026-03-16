From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Mon, 16 Mar 2026 10:11:09 +0000
Message-ID: <500282.c4066558677@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4066558677
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vacy Yeah, seems you got it. Now I have such log:
```
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: ✓ redis is configured
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: ✓ push server is receiving redis messages
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: ✓ push server can load mount info from database
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: ✓ push server can connect to the Nextcloud server
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: 🗴 push server is not a trusted proxy by Nextcloud or another proxy in the chain.
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   Nextcloud resolved the following client address for the test request: "::1" instead of the expected "1.2.3.4" test value.
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   The following trusted proxies are currently configured: "127.0.0.1", "::1", "127.0.0.1", "::1", "192.168.0.0/24"
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   The following x-forwarded-for header was received by Nextcloud: "::1"
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:     from the following remote: ::1
Mar 16 17:05:34 neovi nextcloud-occ[1597351]: ✓ All proxies in the chain appear to be trusted by Nextcloud
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   One of the proxies is the chain (probably ::1) seems to have stripped the x-forwarded-for header
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   Please configure the reverse proxy at ::1 to not strip the x-forwarded-for header
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   If you're having issues getting the trusted proxy setup working, you can try bypassing any existing reverse proxy
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   in your setup by setting the `NEXTCLOUD_URL` environment variable to point directly to the internal Nextcloud webserver url
Mar 16 17:05:34 neovi nextcloud-occ[1597351]:   (You will still need the ip address of the push server added as trusted proxy)
```
Which is spooky too. Push server got ::1 address and such address is in trusted proxies list, but it fails.

P. S. how to manage auto-update together with nix_rebuild?
