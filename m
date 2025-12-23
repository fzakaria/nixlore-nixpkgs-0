From: "skissue" <skissue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Tue, 23 Dec 2025 04:01:53 +0000
Message-ID: <473068.c3685005482@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3685005482
X-GitHub-Login: skissue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more experimentation, I can confidently say that `run0` works well without the SUID wrapper with the default `pkttyagent`. I tried to rebuild `polkit-kde-authentication-agent-1`, but it depends on `qtwebengine` and unfortunately compiling a web engine is simply infeasible for me :(. `pkexec` still gives me the following error:

```
** (process:19011): WARNING **: 22:59:12.554: Unknown line 'polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie' from helper
==== AUTHENTICATION FAILED ====
Error executing command as another user: Not authorized

This incident has been reported.
```

I'm a bit out of my league with what is broken here. It would be great if someone with better hardware could do a proper build to test.
