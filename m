From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaction: 2.3.0 -> 2.3.1; reaction-plugin-nftables: init
Date: Tue, 05 May 2026 23:09:37 +0000
Message-ID: <516622.c4383805225@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622#issuecomment-4383805225
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```yaml
patterns:
  ip:
    ignorecidr:
    - 127.0.0.0/8
    - ::1/128
    ipv4mask: 24
    ipv6mask: 48
    type: ip
plugins:
  nftables:
    check_root: true
    path: /nix/store/jska9p58i26z5z67gj96ljbxz896f5lb-reaction-plugin-nftables-2.3.1/bin/reaction-plugin-nftables
    systemd: true
    systemd_options:
      CapabilityBoundingSet:
      - ~CAP_NET_ADMIN
      - ~CAP_PERFMON
streams:
  nginx-bots:
    cmd:
    - tail
    - -n0
    - -f
    - /var/log/nginx/access.log
    filters:
      bots:
        actions:
          ban:
            options:
              action: add
              set: reaction
              version: ip
            type: nftables
          unban:
            after: 720h
            options:
              action: delete
              set: reaction
              version: ip
            type: nftables
        regex:
        - ^<ip>.*"[^"]*(?i:AI2Bot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Amazonbot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Applebot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Applebot-Extended)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Bytespider)[^"]*"$
        - ^<ip>.*"[^"]*(?i:CCBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:ChatGPT-User)[^"]*"$
        - ^<ip>.*"[^"]*(?i:ClaudeBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Diffbot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:DuckAssistBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:FacebookBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Google-Extended)[^"]*"$
        - ^<ip>.*"[^"]*(?i:GPTBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Kangaroo Bot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Meta-ExternalAgent)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Meta-ExternalFetcher)[^"]*"$
        - ^<ip>.*"[^"]*(?i:OAI-SearchBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:omgili)[^"]*"$
        - ^<ip>.*"[^"]*(?i:PerplexityBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Timpibot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Webzio-Extended)[^"]*"$
        - ^<ip>.*"[^"]*(?i:YouBot)[^"]*"$
        - ^<ip>.*"[^"]*(?i:Chrome/(?:[0-9]|[1-9]d|1[0-3]d|14[0-4]).)[^"]*"$
  ssh:
    cmd:
    - journalctl
    - --follow
    - --lines=0
    - --unit
    - sshd
    filters:
      failed_login:
        actions:
          ban:
            options:
              action: add
              set: reaction
              version: ip
            type: nftables
          unban:
            after: 48h
            options:
              action: delete
              set: reaction
              version: ip
            type: nftables
        regex:
        - 'banner exchange: Connection from <ip> port .*'
        - Connection reset by <ip> port .*
        - Connection closed by authenticating user .* <ip> port .*
        - Connection closed by invalid user .* <ip> port .*
        - Connection closed by <ip> port .*
        - Disconnected from authenticating user .* <ip> port .*
        - Invalid user .* from <ip> port .*
        - Unable to negotiate with <ip> port .*
        retry: 15
        retryperiod: 2h
```
How many bans? I don't know. I started this less than 48 hours ago.
