From: "chenxiaolong" <chenxiaolong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: can't login or create local account with the 10.1.X
Date: Thu, 19 Mar 2026 19:06:16 +0000
Message-ID: <498025.c4092628475@nixpkgs.nixlore.dev>
In-Reply-To: <498025@nixpkgs.nixlore.dev>
References: <498025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498025#issuecomment-4092628475
X-GitHub-Login: chenxiaolong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad you got it working! Figuring that out was quite the rabbit hole...

I first tried using an SSH tunnel with `ssh -L 8443:localhost:8443 host` and connected to `https://localhost:8443`, which worked. Then I updated my firewall to allow direct connections and `https://host:8443` also worked. Then I tried running a:
```bash
sudo socat TCP4-LISTEN:8444,fork,reuseaddr openssl:localhost:8443,verify=0
```
process to decrypt the traffic and pointed Caddy at `http://localhost:8444` with no TLS so I could capture and inspect it. To my frustration, that also worked.

That made me suspect something was up with Caddy's TLS handling that doesn't happen with plain old unencrypted HTTP. I have certificate validation enabled with:
```
unifi.int.chiller3.com {
    # ...

    reverse_proxy https://localhost:8443 {
        transport http {
            tls_trust_pool file /etc/pki/unifi/ca.crt
            tls_server_name UniFi
        }
    }
}
```

so I was playing around with disabling validation and looking at the TLS handshake in case Unifi was looking at the hostname sent as part of TLS SNI.

I was just working on setting up 2 `socat` processes for TLS -> HTTP -> TLS to inspect the traffic when Caddy is doing TLS to the backend, but happened to remember reading about some breaking change in the Caddy 2.11 changelog. I build Caddy from source because I use some plugins, so I tend to read most of those. Sure enough, I went back to reread the changelog and that `Host` header change was indeed the cause of the issue.
