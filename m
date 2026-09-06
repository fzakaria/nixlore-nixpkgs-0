From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.google-play-scraper: init at 1.2.7, python3Packages.shelljob: init at 0.6.3, python3Packages.apksigtool: init at 0.1.0, python3Packages.httptools: init at 5.0.0, python3Packages.libsast: init at 3.1.8, mobsf: init at 4.5.2
Date: Sun, 06 Sep 2026 20:12:06 +0000
Message-ID: <435936.c5561867214@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936#issuecomment-5561867214
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still some errors, but basic functionality is given.

> [ERROR] 06/Sep/2026 20:06:07 - [ERROR] Trackers DB Update
>  File "/nix/store/wszy95xbv76v2frjwwahh8srnb8ijvwv-mobsf-4.5.2/lib/python3.14/site-packages/mobsf/MalwareAnalyzer/views/Trackers.py", line 69, in _update_tracker_db
> > with open(self.tracker_db, 'wb') as wfp:
>
> PermissionError: [Errno 13] Permission denied: '/home/worker/.MobSF/signatures/exodus_trackers'


> [ERROR] 06/Sep/2026 20:06:08 - Decompiling with JADX failed
>  File "/nix/store/wszy95xbv76v2frjwwahh8srnb8ijvwv-mobsf-4.5.2/lib/python3.14/site-packages/mobsf/StaticAnalyzer/views/android/converter.py", line 101, in apk_2_java
> > os.chmod(str(jadx), stat.S_IEXEC)
>
> FileNotFoundError: [Errno 2] No such file or directory: '/home/worker/.MobSF/tools/jadx/jadx-1.5.0/bin/jadx'


Feel free to test it using: 
```sh
nix -L build -f . mobsf
MOBSF_DISABLE_AUTHENTICATION=1 ./result/bin/mobsf
```
