From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Fri, 27 Feb 2026 15:01:11 +0000
Message-ID: <493887.c3973408716@nixpkgs.nixlore.dev>
In-Reply-To: <493887@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#issuecomment-3973408716
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by cherry picking commits on https://github.com/jaredmontoya/nixpkgs/tree/nixos-unstable-wyoming and using it as my flake input.
Zeroconf was enabled by default and errored out:
```shell
Feb 27 14:16:32 host systemd[1]: Started Wyoming faster-whisper server instance english.
Feb 27 14:16:34 host wyoming-faster-whisper[310542]: INFO:wyoming_faster_whisper.sherpa_handler:Downloading https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-nemo-parakeet-tdt-0.6b-v2-int8.tar.bz2
Feb 27 14:17:50 host wyoming-faster-whisper[310542]: Traceback (most recent call last):
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/67kr49pdyzwa4gm2cvg1f5k62j38ac9s-wyoming-faster-whisper-3.1.0/bin/.wyoming-faster-whisper-wrapped", line 9, in <module>
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     sys.exit(run())
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:              ~~~^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/67kr49pdyzwa4gm2cvg1f5k62j38ac9s-wyoming-faster-whisper-3.1.0/lib/python3.13/site-packages/wyoming_faster_whisper/__main__.py", line 249, in run
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     asyncio.run(main())
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     ~~~~~~~~~~~^^^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 195, in run
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     return runner.run(main)
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:            ~~~~~~~~~~^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 118, in run
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     return self._loop.run_until_complete(task)
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_events.py", line 725, in run_until_complete
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     return future.result()
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:            ~~~~~~~~~~~~~^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/67kr49pdyzwa4gm2cvg1f5k62j38ac9s-wyoming-faster-whisper-3.1.0/lib/python3.13/site-packages/wyoming_faster_whisper/__main__.py", line 229, in main
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     hass_zeroconf = HomeAssistantZeroconf(
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:         name=args.zeroconf, port=tcp_server.port, host=tcp_server.host
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     )
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/yqiliyg4drxhg9mc8d2y3qli6bfzlqz7-python3.13-wyoming-1.8.0/lib/python3.13/site-packages/wyoming/zeroconf.py", line 37, in __init__
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     self._aiozc = AsyncZeroconf()
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:                   ~~~~~~~~~~~~~^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/6pcg1dp27l4p3kpm4bhhrkvfr8yvyp9h-python3.13-zeroconf-0.148.0/lib/python3.13/site-packages/zeroconf/asyncio.py", line 171, in __init__
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     self.zeroconf = zc or Zeroconf(
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:                           ~~~~~~~~^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:         interfaces=interfaces,
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:         ^^^^^^^^^^^^^^^^^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     ...<2 lines>...
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:         apple_p2p=apple_p2p,
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:         ^^^^^^^^^^^^^^^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     )
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     ^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/6pcg1dp27l4p3kpm4bhhrkvfr8yvyp9h-python3.13-zeroconf-0.148.0/lib/python3.13/site-packages/zeroconf/_core.py", line 182, in __init__
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:                                      ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/6pcg1dp27l4p3kpm4bhhrkvfr8yvyp9h-python3.13-zeroconf-0.148.0/lib/python3.13/site-packages/zeroconf/_utils/net.py", line 453, in create_sockets
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     normalized_interfaces = normalize_interface_choice(interfaces, ip_version)
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/6pcg1dp27l4p3kpm4bhhrkvfr8yvyp9h-python3.13-zeroconf-0.148.0/lib/python3.13/site-packages/zeroconf/_utils/net.py", line 185, in normalize_interface_choice
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     adapters = ifaddr.get_adapters()
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:   File "/nix/store/mg205vs1g5jawz4nf53ibcczg46cmn1h-python3.13-ifaddr-0.2.0/lib/python3.13/site-packages/ifaddr/_posix.py", line 56, in get_adapters
Feb 27 14:17:50 host wyoming-faster-whisper[310542]:     raise OSError(eno, os.strerror(eno))
Feb 27 14:17:50 host wyoming-faster-whisper[310542]: OSError: [Errno 97] Address family not supported by protocol
Feb 27 14:17:50 host systemd[1]: wyoming-faster-whisper-english.service: Main process exited, code=exited, status=1/FAILURE
Feb 27 14:17:50 host systemd[1]: wyoming-faster-whisper-english.service: Failed with result 'exit-code'.
Feb 27 14:17:50 host systemd[1]: wyoming-faster-whisper-english.service: Consumed 1min 13.430s CPU time, 2.3G memory peak, 51.8M read from disk, 489.4M written to disk, 475.6M incoming IP traffic, 1.3M outgoing IP traffic.
```
But once zeroconf was disabled it worked perfectly with this configuration:
```nix
english = {
  zeroconf.enable = false;
  enable = true;
  uri = "tcp://127.0.0.1:10300";
  language = "en";
};
```
Because the language is english it downloaded parakeet v2 for sherpa, I noticed a boost in speech processing speed compared to faster-whisper.
