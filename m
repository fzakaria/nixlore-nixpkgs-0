From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Mon, 16 Mar 2026 10:20:01 +0000
Message-ID: <500282.c4066608988@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4066608988
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work, if I further switch to nginx from caddy. Now:
```
Mar 16 17:14:36 neovi nextcloud-occ[1605855]: ✓ redis is configured
Mar 16 17:14:36 neovi nextcloud-occ[1605855]: ✓ push server is receiving redis messages
Mar 16 17:14:36 neovi nextcloud-occ[1605855]: ✓ push server can load mount info from database
Mar 16 17:14:36 neovi nextcloud-occ[1605855]: ✓ push server can connect to the Nextcloud server
Mar 16 17:14:36 neovi nextcloud-occ[1605855]: ✓ push server is a trusted proxy
Mar 16 17:14:37 neovi nextcloud-occ[1605855]: ✓ push server is running the same version as the app
Mar 16 17:14:37 neovi nextcloud-occ[1605855]:   configuration saved
Mar 16 17:14:37 neovi systemd[1]: nextcloud-notify_push_setup.service: Deactivated successfully.
Mar 16 17:14:37 neovi systemd[1]: Finished nextcloud-notify_push_setup.service.
```

`nextcloud-occ notify_push:metrics
` gives me:

```
Active connection count: 1
Active user count: 1
Total connection count: 1
Total database query count: 1
Events received: 9
Messages sent: 0
Messages sent (file): 0
Messages sent (notification): 0
Messages sent (activity): 0
Messages sent (custom): 0
```

Is it supposed to work that way?
