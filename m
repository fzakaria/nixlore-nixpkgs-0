From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 7.2.3 -> 7.3.0
Date: Mon, 15 Sep 2025 16:13:36 +0000
Message-ID: <443185.c3292945783@nixpkgs.nixlore.dev>
In-Reply-To: <443185@nixpkgs.nixlore.dev>
References: <443185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443185#issuecomment-3292945783
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I updated my configuration to point `services.peertube.package = unstable.peertube`, and I am facing the following error:

```
Sep 15 18:11:01 machinename systemd[1]: Stopped PeerTube daemon.
Sep 15 18:11:01 machinename systemd[1]: peertube.service: Consumed 1min 57.069s CPU time, 791.3M memory peak, 299.4M read from disk, 1M written to disk, 1.2M incoming IP traffic, 2.2M outgoing IP traffic.
Sep 15 18:11:02 machinename systemd[1]: /etc/systemd/system/peertube.service:62: System call all is not known, ignoring.
Sep 15 18:11:02 machinename systemd[1]: Started PeerTube daemon.
Sep 15 18:11:04 machinename peertube[2862024]: webfinger.js v2.8.2 loaded
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.860 info: Using following configuration file hierarchy: /var/lib/peertube/config/default.yaml -> /var/lib/peertube/config/production.json -> /var/lib/peertube/config/local.yaml -> /var/lib/peertube/config/local-production.json.
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.861 warn: SMTP is not configured so the contact form will not work.
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.861 warn: Directory of uploads should not be in the production directory of PeerTube. Please check your production configuration file.
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.942 info: i18n initialized with locales: ar, ca-ES, cs-CZ, de-DE, el-GR, en-US, eo, es-ES, eu-ES, fa-IR, zh-Hant-TW, zh-Hans-CN, vi-VN, uk-UA, tr-TR, tok, th-TH, sv-SE, sq, sk-SK, ru-RU, pt-BR, pl-PL, pt-PT, oc, nn, nl-NL, nb-NO, kab, ja-JP, is, hu-HU, gl-ES, hr, it-IT, gd, fi-FI, fr-FR
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.944 info: Begin migrations.
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.945 info: Executing 0900-uploads.js migration script.
Sep 15 18:11:04 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:04.958 info: Executing 0905-playlist-channel-position.js migration script.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.075 info: Executing 0910-user-language.js migration script.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.079 info: Executing 0915-runner-version.js migration script.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.083 info: Executing 0920-token-sessions.js migration script.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.087 info: Executing 0925-live-schedule-at.js migration script.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.091 info: Migrations finished. New migration version schema: 925
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.212 info: Database peertube is ready.
Sep 15 18:11:05 machinename peertube[2862024]: [video.domainname.eu:443] 2025-09-15 18:11:05.222 error: Cannot install application. {
Sep 15 18:11:05 machinename peertube[2862024]:   "err": {
Sep 15 18:11:05 machinename peertube[2862024]:     "stack": "Error: ENOENT: no such file or directory, mkdir '/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage'",
Sep 15 18:11:05 machinename peertube[2862024]:     "message": "ENOENT: no such file or directory, mkdir '/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage'",
Sep 15 18:11:05 machinename peertube[2862024]:     "errno": -2,
Sep 15 18:11:05 machinename peertube[2862024]:     "code": "ENOENT",
Sep 15 18:11:05 machinename peertube[2862024]:     "syscall": "mkdir",
Sep 15 18:11:05 machinename peertube[2862024]:     "path": "/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage"
Sep 15 18:11:05 machinename peertube[2862024]:   }
Sep 15 18:11:05 machinename peertube[2862024]: }
Sep 15 18:11:05 machinename systemd[1]: peertube.service: Main process exited, code=exited, status=255/EXCEPTION
Sep 15 18:11:05 machinename systemd[1]: peertube.service: Failed with result 'exit-code'.
Sep 15 18:11:05 machinename systemd[1]: peertube.service: Consumed 3.450s CPU time, 186.8M memory peak, 7.5M read from disk.
Sep 15 18:11:25 machinename systemd[1]: peertube.service: Scheduled restart job, restart counter is at 1.
Sep 15 18:11:25 machinename systemd[1]: Started PeerTube daemon.
Sep 15 18:11:27 machinename peertube[2862151]: webfinger.js v2.8.2 loaded
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.353 info: Using following configuration file hierarchy: /var/lib/peertube/config/default.yaml -> /var/lib/peertube/config/production.json -> /var/lib/peertube/config/local.yaml -> /var/lib/peertube/config/local-production.json.
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.354 warn: SMTP is not configured so the contact form will not work.
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.354 warn: Directory of uploads should not be in the production directory of PeerTube. Please check your production configuration file.
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.433 info: i18n initialized with locales: ar, ca-ES, de-DE, cs-CZ, el-GR, en-US, eo, es-ES, fa-IR, eu-ES, zh-Hant-TW, zh-Hans-CN, vi-VN, uk-UA, tr-TR, tok, th-TH, sv-SE, sq, sk-SK, pt-PT, ru-RU, pt-BR, pl-PL, nn, nl-NL, oc, nb-NO, kab, ja-JP, is, hr, it-IT, hu-HU, gl-ES, gd, fr-FR, fi-FI
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.560 info: Database peertube is ready.
Sep 15 18:11:27 machinename peertube[2862151]: [video.domainname.eu:443] 2025-09-15 18:11:27.573 error: Cannot install application. {
Sep 15 18:11:27 machinename peertube[2862151]:   "err": {
Sep 15 18:11:27 machinename peertube[2862151]:     "stack": "Error: ENOENT: no such file or directory, mkdir '/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage'",
Sep 15 18:11:27 machinename peertube[2862151]:     "message": "ENOENT: no such file or directory, mkdir '/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage'",
Sep 15 18:11:27 machinename peertube[2862151]:     "errno": -2,
Sep 15 18:11:27 machinename peertube[2862151]:     "code": "ENOENT",
Sep 15 18:11:27 machinename peertube[2862151]:     "syscall": "mkdir",
Sep 15 18:11:27 machinename peertube[2862151]:     "path": "/nix/store/yq8akl5yaadjnf36210n2p3w3pi7jvfz-peertube-7.3.0/storage"
Sep 15 18:11:27 machinename peertube[2862151]:   }
Sep 15 18:11:27 machinename peertube[2862151]: }
```
