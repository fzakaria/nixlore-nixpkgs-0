From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Thu, 18 Jun 2026 20:01:28 +0000
Message-ID: <478174.c4745687512@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-4745687512
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My idea would be to wait for network and then ping the printer or some such thing to make sure that we don't bother adding it, if it can't even be reached. That should produce a log message to let the user know why their printer wasn't added.

This would need starting a persistent process, potentially one per printer (otherwise a single offline printer will block the others) and do IPP requests (ping is not enough, maybe the host is up but the IPP port is not ready yet).

It's not that it's impossible, but it's complex and still suboptimal: you could just get the ppd file once, place it in your configuration and `ensurePrinters` will then always work, even if the printer is unreachable.
