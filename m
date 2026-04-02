From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 14:54:43 +0000
Message-ID: <505874.c4178477492@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4178477492
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after reading the src of go's unix library that ssh-tpm-agent interacts with to to keyctl stuff, I originally thought that it would just link against the keyctl library ( keyctl itself is a syscall ), but if its does really need the binary keyctl, then yes you need to wrap it to set the path.

Make sure to import `makeWrapper` and `keyutils` and pass them into buildInputs.
This is what you'd add to the drv:
```nix
  postFixup = ''
  wrapProgram $out/bin/ssh-tpm-agent \
    --set PATH ${lib.makeBinPath [
      keyutils
    ]}
  '';
  ```
  This builds on my system, however I haven't done any tests.
  
  If this is anything to go by, then it works:
  ```
  nix-store --query --references  /nix/store/4ykvxi8p8z3m4awn0i03jgkyw6q0qvzc-ssh-tpm-agent-0.8.0
/nix/store/2ly61i1c0ipwq73w2102lr6px5mlfsjb-iana-etc-20251215
/nix/store/a6kd5v5x97jnyyzbmiild0m1ikn5yfmg-mailcap-2.1.54
/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51
/nix/store/bga5xf95jaypy385hvxm4h3yxl3m1566-openssl-3.6.1
/nix/store/h15ranlgwagilr6ajd7ich6d896kf9zd-tzdata-2026a
/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9
/nix/store/jbsc7gkd508h1wsvfx3l8am18hx3bjc0-keyutils-1.6.3
/nix/store/4ykvxi8p8z3m4awn0i03jgkyw6q0qvzc-ssh-tpm-agent-0.8.0
```
