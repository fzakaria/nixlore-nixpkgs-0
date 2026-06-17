From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 17 Jun 2026 01:20:19 +0000
Message-ID: <522341.c4725046063@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4725046063
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without looking into this in detail, that seems like an awful lot of complexity and worry for maintenance. I think I liked the previous version better tbh.

I agree it is a lot of complexity.

To be fair, I don't think we'll have to touch it that often. The code just extracts the `Wants` property of `xdg-desktop-autostart.target`, as those are the autostart services themselves, and waits for each to execute, one at a time.

The main sources of complexity here are:

1. Special handling of `\` characters in functions like `get_unit_info`.
  - This can be simplified if we add the assumption that every unit that ends in `@autostart.service` is wanted by `xdg-desktop-autostart.target`.

2. Waiting for a `Type=exec` service to execute once
  - Functions such as `wait_for_unit` don't work here because services with `Type=exec` have the following lifecycle, by default: inactive -> active -> inactive. As such, if you use `wait_for_unit`, it will throw an exception. This is intended by design, as the doc-string says that it will throw an exception if the `ActiveState` is inactive. Therefore, to wait for a `Type=exec` service to execute once, we simply wait until its `ActiveState` is `inactive` and it has an `ExecMainExitTimestamp`.
  - I don't know of a way to simplify this.

However, the previous version would either need a lot of complexity for other tests like `disabled`, or it would take a very long time to execute.

For instance, `disabled` needs to check that the file doesn't exist. Without knowing when the units finish, a solution is to sleep for a fixed duration and ensure the file doesn't exist afterwards. If we go by the previous version, this would use a sleep duration of 90s. That's 90s that every execution of the test sleeps for, even if the autostarted units (none, in this case) finished in less than a second.

Another solution would be to dynamically generate a service that is also triggered by `run-xdg-autostart.target` (our custom target), but would be ordered to only run **after** all of the autostart units finished, and would have a `Requires` dependency on all of them. That way, I think, the service would only execute after all of the autostart services finish, which we could then use to create a marker file. The test would wait for the marker file to be created, and, after that, run all of the necessary assertions. IMO, this is similar complexity to the current solution, if not higher complexity...
