From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: default values for BIND and METRICS_BIND fail the module's own assertions
Date: Tue, 25 Nov 2025 11:17:45 +0000
Message-ID: <464783.c3575130397@nixpkgs.nixlore.dev>
In-Reply-To: <464783@nixpkgs.nixlore.dev>
References: <464783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464783#issuecomment-3575130397
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the history, that helps understand the why of it.

> In your case you have multiple anubis instances listening on TCP and since you don't care about metrics you left the default config and it triggers the assert. Is that right?

Correct. Would love if I could just shut off metrics entirely and not worry about it but that's not straightforward as you mentioned.

> we decided to migrate default values later, i.e. after users hit the asserts or the warnings and fix their configuration.

Ah ha, so there is in fact a reason the default doesn't do the same already. That seems like a reasonable approach assuming most people out there are relying on and reading from the default socket path while only running a single instance. Seems really bad for anyone who tries to add a second instance in the meantime, but I guess that's a limited number of people.

If it's by design that's all I need to know. Closing and moving forward with the ugly fix. Thanks for the details.
