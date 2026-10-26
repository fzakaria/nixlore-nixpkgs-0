From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: check writeable dir for dbus address fallback
Date: Mon, 26 Oct 2026 18:09:32 +0000
Message-ID: <572140.c6423735566@nixpkgs.nixlore.dev>
In-Reply-To: <572140@nixpkgs.nixlore.dev>
References: <572140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572140#issuecomment-6423735566
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this get a `backport release-26.05` label?

On 26.05 this breaks any service that runs `soffice` as a systemd `DynamicUser`, e.g. `services.stirling-pdf`: `/run` exists but isn't writable, so `mkdir -p /run/user/$UID` fails under the wrapper's `bash -e` before the `/tmp` fallback is reached. Every office→PDF conversion (xlsx, docx, csv, …) then dies with:

```
mkdir: cannot create directory '/run/user': Permission denied
```

I'm working around it locally with `libreoffice.override { dbusVerify = false; }` for now. Thanks for the fix!



---
Drafted with Claude Code; I reviewed it before posting.
