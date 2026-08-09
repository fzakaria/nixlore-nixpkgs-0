From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.1.0 -> 6.2.0
Date: Sun, 09 Aug 2026 13:03:35 +0000
Message-ID: <549923.c5231660573@nixpkgs.nixlore.dev>
In-Reply-To: <549923@nixpkgs.nixlore.dev>
References: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923#issuecomment-5231660573
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes. `--verbose` shows that it seems to be missing TLS root certs.
```
 2026-08-09 09:01:53:082 [belle-sip] MESSAGE Trying to connect to [TLS://::ffff:208.100.60.57:5061]
 2026-08-09 09:01:53:082 [liblinphone] MESSAGE fill_auth_info(): no auth info found
 2026-08-09 09:01:53:082 [belle-sip] ERROR Could not load root ca from ../share/linphone/rootca.pem: No such file or directory
 2026-08-09 09:01:53:082 [belle-sip] MESSAGE Channel [0x7296ac328160]: Connected at TCP level, now doing TLS handshake with cname=toronto8.voip.ms
 2026-08-09 09:01:53:082 [belle-sip] MESSAGE Channel [0x7296ac328160]: SSL handshake in progress...
...
 2026-08-09 09:01:53:083 [belle-sip] ERROR Channel [0x7296ac328160]: SSL handshake failed : SSL - No CA Chain is set, but required to operate
 2026-08-09 09:01:53:083 [belle-sip] ERROR Cannot connect to [TLS://toronto8.voip.ms:5061]
 2026-08-09 09:01:53:083 [belle-sip] MESSAGE channel[0x7296ac328160]: entering state ERROR
 2026-08-09 09:01:53:196 [belle-sip] MESSAGE transaction [0x7296ac21bc50] channel state changed to [ERROR]
 2026-08-09 09:01:53:196 [belle-sip] MESSAGE Refresher[0x7296ac0be410]: scheduling next timer in 0 ms for purpose [retry]
 2026-08-09 09:01:53:196 [liblinphone] MESSAGE Register refresher [503] reason [io error] for proxy [<sip:toronto8.voip.ms;transport=tls>]
 2026-08-09 09:01:53:196 [liblinphone] MESSAGE Account [0x7296ac07f5c0] ("265529" <sip:265529@toronto8.voip.ms>) is moving from state [LinphoneRegistrationProgress] to [LinphoneRegistrationFailed] on core [0x7296ac00ba40]
 ```
