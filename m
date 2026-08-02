From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: test installed binaries
Date: Sun, 02 Aug 2026 00:20:48 +0000
Message-ID: <547963.c5154159907@nixpkgs.nixlore.dev>
In-Reply-To: <547963@nixpkgs.nixlore.dev>
References: <547963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547963#issuecomment-5154159907
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat let me know if/when you need help with extracting the files.

The `ips` reports are just JSON objects with some stack traces and such. You can find them somewhere here:

```
sudo find /Library/Logs/DiagnosticReports \
  -type f -name '*.ips' -mmin -$((...)) \
  -exec grep -lE '/nix/store/[^"]*-man-db-[^"]*/bin/man' {} +
```

Though you may need to adjust `grep` filter, not 100% sure that one will hit the crash.
