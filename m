From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 2.1.0 -> 3.0.1
Date: Sat, 25 Oct 2025 21:50:16 +0000
Message-ID: <455317.c3447789316@nixpkgs.nixlore.dev>
In-Reply-To: <455317@nixpkgs.nixlore.dev>
References: <455317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455317#issuecomment-3447789316
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you fix `coolercontrol.coolercontrold.passthru.tests.version` while you're here? Must've gotten borked by a past bump.

```
building '/nix/store/2rvqr4s3shmplhbsmrqmqs75pch12v5c-coolercontrold-3.0.1-test-version.drv'...
Version string 'v3.0.1' not found!
The output was:
[2025-10-25T21:46:07Z INFO  coolercontrold::logger] System Info:
    CoolerControlD 3.0.1
    Name:       
    OS:         Linux
    Host:       localhost
    Kernel:     6.17.3
    Arch:       x86_64
    Board Manufacturer: 
    Board Name:         
    Board Version:      
    BIOS Manufacturer:  
    BIOS Version:       
    
[2025-10-25T21:46:07Z INFO  coolercontrold::liqctld] Python Version detected: 3.13.8 (main, Oct  7 2025, 12:01:51) [GCC 14.3.0]
[2025-10-25T21:46:07Z INFO  coolercontrold::liqctld] liquidctl version detected: 1.15.0
error: builder for '/nix/store/2rvqr4s3shmplhbsmrqmqs75pch12v5c-coolercontrold-3.0.1-test-version.drv' failed with exit code 1;
```

Should only require dropping the `version = "v${version}"` line, and the comment explaining its necessity (which is now outdated).
