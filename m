From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_25-ea: init at 25-ea-32
Date: Sun, 03 Aug 2025 05:59:28 +0000
Message-ID: <430508.c3147192938@nixpkgs.nixlore.dev>
In-Reply-To: <430508@nixpkgs.nixlore.dev>
References: <430508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430508#issuecomment-3147192938
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@farnoy This isn't working yet and it's related to `libonnxruntime.so`. Whether I use your  `autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1.18.0" ];` patch or not when I try:

```
 NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixpkgs-jdk-ea/nixpkgs?ref=msgilligan/graalvm-oracle-25ea#graalvmPackages.graalvm-oracle_25-ea 
 ```
 
 I get:
 
 ```
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libonnxruntime.so.1 wanted by /nix/store/1v5q6akwaiwwdgzql380p6issk4yn1pm-graalvm-oracle-25-ea-31/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
 
Resolving these kind of build issues is (currently) over my head, so I'm calling it quits for the day.
