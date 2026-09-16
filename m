From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Wed, 16 Sep 2026 07:26:54 +0000
Message-ID: <563241.c5693658338@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5693658338
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround to continue with 1.18.30 working:

1. check on logs failed session id with `cat ~/.local/share/opencode/log/opencode.log`
2. run:

   ```sh
   nix shell \
     github:NixOS/nixpkgs/abec4804aa876d4d80467d71d4727bf81c19e1c9#opencode \
     -c opencode \
     --session ses_session_id
   ```

3. continue your job

TLDR:

```
OpenCode 1.18.30
    │
    ├── built with newer Bun  -> crashes
    │
    └── built with Bun 1.3.13 -> works
```
