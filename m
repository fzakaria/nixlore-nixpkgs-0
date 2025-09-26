From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: add X-IgnoreStartFailure Unit option
Date: Fri, 26 Sep 2025 19:49:56 +0000
Message-ID: <446295.c3340253995@nixpkgs.nixlore.dev>
In-Reply-To: <446295@nixpkgs.nixlore.dev>
References: <446295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446295#issuecomment-3340253995
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there not better ways to avoid this issue? This feels like a code smell by trying to side-step a badly written service and making it `switch-to-configuration`'s problem. If a service requires certain conditions to activate, then it should configure itself to check for those conditions and stop gracefully (such as by using the various `Condition*=` checks defined in `systemd.unit(5)`.

I feel like adding something like this makes it easy for people to just throw away the goal of writing a robust service in favour of having its erroneous failures be ignored. This doesn't feel like the right way to go about this issue. I also see no benefit for consumers, who will be just as confused and concerned seeing their services fail to start after a `switch-to-configuration`. It's just a hidden way to bypass an issue that's entirely on the service itself.
