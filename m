From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 19:14:42 +0000
Message-ID: <458241.c3508704601@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3508704601
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this looks more like a problem with the websockets package than with curl-cffi. Is there an upstream issue for websockets?

No, websockets is working as designed. (I worked with the team that created Websockets for several years, I know the spec inside and out.)

curl-cffi launches an `echo` server that runs forever. From the filed bug (which was filed with python-websockets 15):
> This is breaking in the echo method. Websocket connections can close unexpectedly, such as when either side goes offline, and should throw an error (websockets.exceptions.ConnectionClosedError in this case). See https://datatracker.ietf.org/doc/html/rfc6455#section-7.2
>
>In this case, we've torn down the test environment and the server happened to be closed first. It's a classic client-server race condition. This causes the test to fail intermittently.
>
> Since nixpkgs rebuilds a package whenever its dependencies update, a rare failure can cause that build to break; it remains broken until someone files a PR to fix the breakage).

In addition, the websockets-python documentation [says](https://websockets.readthedocs.io/en/stable/):

> The new implementation in websockets.asyncio builds upon the Sans-I/O implementation. It adds features that were impossible to provide in the original design. It was introduced in version 13.0.
>
>The historical implementation in websockets.legacy traces its roots to early versions of websockets. While it’s stable and robust, it was deprecated in version 14.0 and it will be removed by 2030.
>
> The new implementation provides the same features as the historical implementation, and then some. If you’re using the historical implementation, you should [upgrade to the new implementation](https://websockets.readthedocs.io/en/stable/howto/upgrade.html).

The other option is `doCheck=false` for all aarch64. That's essentially what lexiforest is [suggesting](https://github.com/lexiforest/curl_cffi/issues/659#issuecomment-3500560126):

> It's an optional dependency used only for unittesting, I will relax it. In the meanwhile, maybe you can choose to just use the required dependencies? I'm not very familiar with the nix system.

And this is how you got https://github.com/lexiforest/curl_cffi/commit/81ec4997493421ad9f5e337f53b9eae9ff4714de
