From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-adi: 0.12.0-1.3.1-1 -> 0.12.0-1.3.1-2
Date: Tue, 09 Jun 2026 17:14:02 +0000
Message-ID: <529942.rc3382526988@nixpkgs.nixlore.dev>
In-Reply-To: <529942.rc3382303907@nixpkgs.nixlore.dev>
References: <529942@nixpkgs.nixlore.dev> <529942.rc3382303907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529942#discussion_r3382526988
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "0.12.0-1.3.1-1";
> +  version = "0.12.0-1.3.1-2";
>    src = fetchFromGitHub {
>      owner = "analogdevicesinc";
>      repo = "openocd";
> -    tag = "0.12.0-1.3.1-1";
> -    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
> +    tag = "0.12.0-1.3.1-2";

Here's my console :)

```console
$ git diff
diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
index 018d9552e39c..4d6fc9500db6 100644
--- a/pkgs/by-name/op/openocd-adi/package.nix
+++ b/pkgs/by-name/op/openocd-adi/package.nix
@@ -11,8 +11,8 @@ openocd.overrideAttrs (old: {
   src = fetchFromGitHub {
     owner = "analogdevicesinc";
     repo = "openocd";
-    tag = "0.12.0-1.3.1-1";
-    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
+    tag = openocd.version;
+    hash = "sha256-MqpVZN6+kcu1bspwcCDOnydQ5tC+MtO4D35KmQFRm1o=";
```

```console
$ nix-build --attr pkgs.openocd-adi
these 2 derivations will be built:
  /nix/store/pknjk0azy4j975k6rani02zvh5jip8z9-source.drv
  /nix/store/mqns3vw3chdw732q2lhhhndzip1r07jx-openocd-adi-0.12.0-1.3.1-1.drv
building '/nix/store/pknjk0azy4j975k6rani02zvh5jip8z9-source.drv'...
structuredAttrs is enabled

trying https://github.com/analogdevicesinc/openocd/archive/refs/tags/0.12.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: Cannot build '/nix/store/pknjk0azy4j975k6rani02zvh5jip8z9-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6znh1x2ajwmqg0b8hv2h2ps2rr1h8qiv-source
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/analogdevicesinc/openocd/archive/refs/tags/0.12.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix-store -l /nix/store/pknjk0azy4j975k6rani02zvh5jip8z9-source.drv
error: Cannot build '/nix/store/mqns3vw3chdw732q2lhhhndzip1r07jx-openocd-adi-0.12.0-1.3.1-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v1k4l0xngiphqk0n4gr69vag3ipa7wyk-openocd-adi-0.12.0-1.3.1-1
error: Build failed due to failed dependency
```
