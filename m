From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 147.0-1 -> 147.0.1-3
Date: Tue, 27 Jan 2026 11:22:47 +0000
Message-ID: <480923.c3804604919@nixpkgs.nixlore.dev>
In-Reply-To: <480923@nixpkgs.nixlore.dev>
References: <480923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480923#issuecomment-3804604919
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an eval problem?! Or are unable to build it? The previous version was also unable to be built by hydra, fwiw. #482250

147.0-1 was in the binary caches for 25.11 though.

https://hydra.nixos.org/build/319511174#tabs-details
```
$ nix path-info --json --store https://cache.nixos.org/ /nix/store/xd19p2ppqwpa0gv0d0fra6y87k98gqwd-librewolf-unwrapped-147.0-1
{
  "/nix/store/xd19p2ppqwpa0gv0d0fra6y87k98gqwd-librewolf-unwrapped-147.0-1": {
    "ca": null,
    "compression": "xz",
    "deriver": "/nix/store/nc39djr5wlm7937gfj103k5pasnxxhch-librewolf-unwrapped-147.0-1.drv",
    "downloadHash": "sha256-8G6qBXReQwc7kqdaS+rAD8UYPL/wSPsgI+9jsZBqSn4=",
    "downloadSize": 83306360,
    "narHash": "sha256-VRhdiAHtw3OfGsryoi3R8vEGZQo7zfKEf0nSbbzQMIg=",
    "narSize": 337473912,
    "references": [...],
    "registrationTime": null,
    "signatures": [
      "cache.nixos.org-1:Wb/kAaiKjsstAOV76sSuXaReF+dcxbQscTfsqzSf7Rgvk98Mwcmb7M7kj417NncZzk2TGrgQNTEIq66SoQbyDA=="
    ],
    "ultimate": false,
    "url": "nar/0zjada8b2qzg4chgnj7hpwy1ii8gq3m4nnm7j8xhfhsyfh2slvph.nar.xz"
  }
}
```

Now I have 5-6 machines where I can't update nixpkgs to more recent 25.11 without pinning librewolf or other workarounds. I think the backport to 25.11 was maybe a bit premature. The struggles with such packages are real and understandable, but I think calling for dropping it is a bit premature.
