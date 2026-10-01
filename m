From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: remove setgid from sendmail wrapper
Date: Thu, 01 Oct 2026 10:04:27 +0000
Message-ID: <568959.c5929177857@nixpkgs.nixlore.dev>
In-Reply-To: <568959@nixpkgs.nixlore.dev>
References: <568959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568959#issuecomment-5929177857
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it breaks:
```
postdrop: warning: mail_queue_enter: create file maildrop/214636.84733: Permission denied
```

Postfix executes postdrop from a fixed location, which is not it's wrapper:
```c
    vstring_sprintf(postdrop_command, "%s/postdrop -r", var_command_dir);
```

Probably the same reason 7813c249ef2025123eddf826c9559923203ad018 was necessary for mailq which is also not supposed to be setgid (it's a multi-call symlink to sendmail)
