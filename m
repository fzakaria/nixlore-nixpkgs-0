From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "lib/strings.concatLines: call concatStringsSep directly"
Date: Tue, 28 Apr 2026 14:14:51 +0000
Message-ID: <514350.c4336034890@nixpkgs.nixlore.dev>
In-Reply-To: <514350@nixpkgs.nixlore.dev>
References: <514350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514350#issuecomment-4336034890
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could've avoided a revert by just checking if the input list is `[]`. It would probably still be more performant than the original version, since it leaves us bounded by the speed of concatStringsSep alone, and we don't have to run a function call on every input.

Yeah i was considering it for a moment. If else vs a function call, Not sure which one is more performant. The second one seemed easier code to reason about. Would be happy to accept another PR, theoretically the if statement should have an edge over the function call.
