From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshfs: `openssh` input should be overridable
Date: Fri, 12 Sep 2025 11:02:21 +0000
Message-ID: <442332.c3284822402@nixpkgs.nixlore.dev>
In-Reply-To: <442332@nixpkgs.nixlore.dev>
References: <442332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442332#issuecomment-3284822402
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the following work for you?

```
sshfs.override { 
  callPackage = newScope { 
    openssh = openssh_gssapi; 
  }; 
}
```

(I do agree that this is not intuitive though)
