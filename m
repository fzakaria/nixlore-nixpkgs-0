From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Sat, 30 May 2026 06:37:31 +0000
Message-ID: <508532.c4581975853@nixpkgs.nixlore.dev>
In-Reply-To: <508532@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#issuecomment-4581975853
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While processing the spindump for the final stage of the analysis, I've realised that the probable culprit is the way electron draws tray icon!

```log
-[NSSceneStatusItem _requestScene]            ## creating a menu-bar (tray) status item
  -[FBSScene activateWithCompletion:]
    -[BSServiceDispatchQueue performAsyncAndWait:]
      _dispatch_async_and_wait_f_slow
        __DISPATCH_WAIT_FOR_QUEUE__
          _dispatch_event_loop_wait_for_ownership
            kevent_id                                                   ## parked in the kernel, waiting
```

so this is a main-thread deadlock - you can find the complete relevant stack [on this gist](https://gist.github.com/kaynetik/ea201cfbbeb6085ce2e3fbe643c66e53).

--

Upstream (maybe) relevant PRs
- https://github.com/podman-desktop/podman-desktop/pull/16335

--

Given that this is the upstream issue, I'll try to tests a simple patch. If that fails, I'll just re-report it there, but from what I've seen of the history of similar issues those rarely get addressed.
So far patch is promising as I didn't experience a crash in 4+h.
