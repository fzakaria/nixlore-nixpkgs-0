From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 16:44:28 +0000
Message-ID: <508784.c4408132603@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4408132603
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so it is just the compression! We have `.tar`, `.tar.gz`, and `.tar.gz.gz` versions here!

```
❯ nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz"
path is '/nix/store/j3s37ndwgjpsgm3gl3l9rlns3cxd1nd9-agent.tar.gz'
1zkd23f37xid79yj5s20n5m1xw4aac1kwqq5ibc20861w0cw1mk8
❯ file /nix/store/j3s37ndwgjpsgm3gl3l9rlns3cxd1nd9-agent.tar.gz
/nix/store/j3s37ndwgjpsgm3gl3l9rlns3cxd1nd9-agent.tar.gz: gzip compressed data, from Unix, original size modulo 2^32 36116480
```

I thought it's a browser bug because Chromium downloads the right thing. But your `wget` seems to do the same thing.

I have `nix-prefetch-url (Nix) 2.34.6`. Not sure why yours would decompress the `.tar.gz`.
