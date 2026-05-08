From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 16:36:54 +0000
Message-ID: <508784.c4408080656@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4408080656
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an x2 size difference between `wget` and `nix-prefetch-url` :confused: . Is `nix-prefetch-url` doing some unpacking and was misleading me all this time? Or is the Internet Archive doing extra gzipping based on User-Agent or something?

```
❯ wget https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz -O agent.tar.gz
Saving 'agent.tar.gz'

❯ file agent.tar.gz  
agent.tar.gz: gzip compressed data, original size modulo 2^32 16549441

❯ stat agent.tar.gz 
  File: agent.tar.gz
  Size: 16538031        Blocks: 32304      IO Block: 4096   regular file
  
❯ sha256sum agent.tar.gz
0b9217e1f7cab420d9f24a7bc3702d7ac1b290849a46acc60cc0478c863a21ee  agent.tar.gz

```

but with `nix-prefetch-url`:
```
❯ nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz" 
path is '/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz'
0hqwbrsdd8qv1irky8p02hjakfa16bdlh9bjrc2njl9rzk8346vi

❯ file /nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz
/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz: POSIX tar archive (GNU)

❯ stat /nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz   
  File: /nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz
  Size: 36116480        Blocks: 70544      IO Block: 4096   regular file

❯ sha256sum /nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz
711b32d0fc39516905cb722548db3241b9a92414e0223f730c1ba3d6745e1c43  /nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz
```
