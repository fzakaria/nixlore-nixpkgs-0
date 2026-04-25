From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlsrpt: add organization name to sender address
Date: Sat, 25 Apr 2026 08:45:24 +0000
Message-ID: <513018.rc3141721239@nixpkgs.nixlore.dev>
In-Reply-To: <513018.r4175349685@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev> <513018.r4175349685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018#discussion_r3141721239
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrpt-reporter/extended_from.patch b/pkgs/by-name/tl/tlsrpt-reporter/extended_from.patch
> @@ -0,0 +1,14 @@
> [...]
> +--- a/tlsrpt_reporter/tlsrpt.py
> ++++ b/tlsrpt_reporter/tlsrpt.py
> +@@ -1266,7 +1266,7 @@ class TLSRPTReportd(VersionedSQLite):
> +         # Call send script
> +         msg = EmailReport()
> +         msg['Subject'] = self.create_email_subject(dom, self.report_id(day, uniqid, dom))
> +-        msg['From'] = self.cfg.sender_address
> ++        msg['From'] = "\"" + self.cfg.organization_name + "\"" + "<" + self.cfg.sender_address + ">"

I don't think we should explicitly quote the org name. Using [f-strings](https://docs.python.org/3/tutorial/inputoutput.html) would make this much cleaner.
