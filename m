From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terminal-notifier: refactor
Date: Tue, 14 Jul 2026 00:35:19 +0000
Message-ID: <533878.c4964211244@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878#issuecomment-4964211244
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- moonraker builds now: dbus-fast tests on Darwin were fixed by 171926f883a3ea50add3939d569a75417982f72c, so #535453 is no longer needed.
- the pinchflat failure is unrelated to this PR: its dependency hex, which does not depend on terminal-notifier, fails in the Darwin sandbox because Mix opens a local TCP socket during compilation. From the [aarch64-darwin review log](https://github.com/cohei/nixpkgs-review-gha/actions/runs/29272955786/job/86895001139#step:6:26217):

    ```
    error: Cannot build '/nix/store/2m3rlcrgaqfmb2ri6w3iww7kkgg5l60s-hex-2.5.1.drv'.
    [...]
             > ** (RuntimeError) failed to start Mix.PubSub, reason: {{:shutdown, {:failed_to_start_child, Mix.PubSub.Subscriber, {%Mix.Error{message: "failed to open a TCP socket in Mix.Sync.PubSub.subscribe/1, reason: :eperm", mix: 1}, [{Mix, :raise, 2, [file: ~c"lib/mix.ex", line: 618]}, {Mix.PubSub.Subscriber, :init, 1, [file: ~c"lib/mix/pubsub/subscriber.ex", line: 21]}, {:gen_server, :init_it, 2, [file: ~c"gen_server.erl", line: 2276]}, {:gen_server, :init_it, 6, [file: ~c"gen_server.erl", line: 2236]}, {:proc_lib, :init_p_do_apply, 3, [file: ~c"proc_lib.erl", line: 333]}]}}}, {:child, :undefined, Mix.PubSub, {Supervisor, :start_link, [[Mix.PubSub.Subscriber], [strategy: :one_for_one, name: Mix.PubSub]]}, :permanent, false, :infinity, :supervisor, [Supervisor]}}
    ```
