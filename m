From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Thu, 25 Dec 2025 04:15:04 +0000
Message-ID: <469378.c3690841710@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3690841710
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash $(nix-build -A rocmPackages.clr.passthru.impureTests.isa-compat)` on that branch might do it but `name = "hip-example-isa-compat";` needs fixed to be `isa-compat`

gfx1036 works:

```

========================================= ROCm System Management Interface =========================================
=================================================== Concise Info ===================================================
Device  Node  IDs              Temp    Power     Partitions          SCLK  MCLK     Fan  Perf  PwrCap  VRAM%  GPU%  
              (DID,     GUID)  (Edge)  (Socket)  (Mem, Compute, ID)                                                 
====================================================================================================================
0       1     0x164e,   859    45.0°C  5.153W    N/A, N/A, 0         N/A   2800Mhz  0%   auto  N/A     3%     0%    
====================================================================================================================
=============================================== End of ROCm SMI Log ================================================
 System minor 3
 System major 10
 agent prop name AMD Ryzen 9 7950X 16-Core Processor
hip Device prop succeeded 
PASSED!
/nix/store/p3cmk6mxalgjk0s2fsnhnsi0rb5s4ldn-test-run-isa-compat
```
