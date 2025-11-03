From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: package does not expose port 8971 for reverse proxy
Date: Mon, 03 Nov 2025 03:56:24 +0000
Message-ID: <457976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457976
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hello,

I installed frigate and setup a camera. The webui is available at http://localhost:5000. however i dont see the service being exposed on port 8971 for authenticated users as mentioned in the [documentation](https://docs.frigate.video/configuration/authentication).

### Steps to reproduce

Here is my config,
```
     services.frigate = {    
        enable = true;    
        hostname = "frigate.domain.com";    
        settings = {    
          mqtt.enabled = false;    
          cameras."test1" = {    
            ffmpeg.inputs = [ {    
              path = "rtsp://127.0.0.1:8554/test1";    
              input_args = "preset-rtsp-restream";    
              roles = [ "record" ];    
            } ];    
          };    
        };    
        };    
    
    services.go2rtc = {    
    enable = true;    
    settings = {    
      streams = {    
        "test1" = [    
          "rtsp://admin:pwd@192.168.1.2:554/h264Preview_01_main"    
        ];    
      };    
      rtsp.listen = ":8554";    
      webrtc.listen = ":8555";    
    };    
  };   
```

### Expected behaviour

Frigate listening on port 8971

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source

### Notify maintainers


@mweinelt 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457976
