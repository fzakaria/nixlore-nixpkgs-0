From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux
Date: Fri, 29 Aug 2025 06:22:09 +0000
Message-ID: <437788.c3235867622@nixpkgs.nixlore.dev>
In-Reply-To: <437788@nixpkgs.nixlore.dev>
References: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3235867622
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Workaround

```nix
  boot.kernelPatches = [ {
    name = "437788";
    patch = null;
    extraConfig = "HIGHMEM4G y";
  } ];
```

At least now I run into another error: `subprocess.TimeoutExpired: Command '['/nix/store/3d0l6jvr4ai95w6076apffb9vdp98jfz-python3-3.13.6/bin/python3.13', '-m', 'nose2', '-v']' timed out after 10 seconds`
