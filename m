From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: allow AF_UNIX when log.file=="syslog"
Date: Tue, 16 Jun 2026 00:34:11 +0000
Message-ID: <532141.rc3417398683@nixpkgs.nixlore.dev>
In-Reply-To: <532141.patch.8c75f138ffdd@nixpkgs.nixlore.dev>
References: <532141@nixpkgs.nixlore.dev> <532141.patch.8c75f138ffdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532141#discussion_r3417398683
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
> @@ -122,6 +130,10 @@
>        schemaVersionBefore23.wait_for_unit("adguardhome.service")
>        schemaVersionBefore23.wait_for_open_port(3000)
>  
> +    with subtest("Logging to syslog test"):
> +      syslogConf.wait_for_unit("adguardhome.service")
> +      syslogConf.wait_for_open_port(3000)

The new “Logging to syslog test” subtest only verifies the service starts and the HTTP port opens; it does not assert that logging is actually going to syslog (i.e., via `/dev/log`/journal). Consider adding an assertion that a log entry from AdGuard Home is present in the journal (or syslog sink) after startup or after triggering a request, so the test meaningfully covers the new `AF_UNIX` allowance.
