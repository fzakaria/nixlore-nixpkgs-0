From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sonic-pi: crashes on first entry of tutorial: terminate called after throwing an instance of 'std::runtime_error'
Date: Sat, 15 Nov 2025 21:40:45 +0000
Message-ID: <461979.c3536930503@nixpkgs.nixlore.dev>
In-Reply-To: <461979@nixpkgs.nixlore.dev>
References: <461979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461979#issuecomment-3536930503
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sonic-pi is nice enough to generate some logs. Here is an error I found in  ~/.sonic-pi/log/ . Not sure if that explains anything

```
$ cat ~/.sonic-pi/log/tau.log 

22:36:21.001 [info] Running TauWeb.Endpoint with cowboy 2.13.0 at 0.0.0.0:38626 (http)
22:36:21.001 [error] Could not warm up static assets: could not find static manifest at "/nix/store/lisc0z16xawxn47mdh3xvqi7xrbiax8l-sonic-pi-4.6.0/app/server/beam/tau/_build/prod/rel/tau/lib/tau-0.1.0/priv/static/cache_manifest.json". Run "mix phx.digest" after building your static files or remove the "cache_static_manifest" configuration from your config files.
22:36:21.001 [info] Access TauWeb.Endpoint at http://localhost:38626
22:36:21.118 [info] API /send-pid-to-daemon -> sending pid to Daemon...
22:36:24.715 [info] Enabling midi cue forwarding 
22:36:24.715 [info] Enabling cue forwarding 
22:36:25.181 [info] Enabling cue forwarding 
22:37:58.085 [info] SIGTERM received - shutting down
```


in `tau_stdouterr.log ` I get 

```
prod
/nix/store/lisc0z16xawxn47mdh3xvqi7xrbiax8l-sonic-pi-4.6.0/app/server/beam/tau/boot-lin.sh : ligne 37 : 507921 Killed                     _build/prod/rel/tau/bin/tau start > $TAU_BOOT_LOG_PATH 2>&1
```
