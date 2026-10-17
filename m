From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebase-memory-mcp: 0.11.0 -> 0.12.0
Date: Sat, 17 Oct 2026 13:02:37 +0000
Message-ID: <574836.c6234198303@nixpkgs.nixlore.dev>
In-Reply-To: <574836@nixpkgs.nixlore.dev>
References: <574836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574836#issuecomment-6234198303
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, with just two source lines changed, this builds on `musl`:

`readelf -l ./result/bin/codebase-memory-mcp`
```
Elf file type is DYN (Position-Independent Executable file)
Entry point 0x2d9e26       
There are 11 program headers, starting at offset 64                   
                                                                          
Program Headers:                                              
  Type           Offset             VirtAddr           PhysAddr          
                 FileSiz            MemSiz              Flags  Align
  PHDR           0x0000000000000040 0x0000000000000040 0x0000000000000040  
                 0x0000000000000268 0x0000000000000268  R      0x8      
  INTERP         0x00000000000002a8 0x00000000000002a8 0x00000000000002a8
                 0x0000000000000069 0x0000000000000069  R      0x1     
      [Requesting program interpreter: /nix/store/grmhizazcz4jilgb70mmwbzpf5bwhqqp-musl-x86_64-unknown-linux-musl-1.2.6/lib/ld-musl-x86_64.so.1]
  LOAD           0x0000000000000000 0x0000000000000000 0x0000000000000000            
                 0x00000000002cfed0 0x00000000002cfed0  R      0x1000              
  LOAD           0x00000000002d0000 0x00000000002d0000 0x00000000002d0000
                 0x0000000001547261 0x0000000001547261  R E    0x1000  
  LOAD           0x0000000001818000 0x0000000001818000 0x0000000001818000               
                 0x00000000107bf772 0x00000000107bf772  R      0x1000      
  LOAD           0x0000000011fd8320 0x0000000011fd8320 0x0000000011fd8320
                 0x0000000001e716d0 0x0000000001ecbb38  RW     0x1000
  DYNAMIC        0x00000000120c7ee0 0x00000000120c7ee0 0x00000000120c7ee0
                 0x0000000000000240 0x0000000000000240  RW     0x8
  TLS            0x0000000011fd8320 0x0000000011fd8320 0x0000000011fd8320  
                 0x0000000000000030 0x0000000000012049  R      0x10 
  GNU_EH_FRAME   0x0000000011f13b4c 0x0000000011f13b4c 0x0000000011f13b4c    
                 0x000000000001aad4 0x000000000001aad4  R      0x4
  GNU_STACK      0x0000000000000000 0x0000000000000000 0x0000000000000000
                 0x0000000000000000 0x0000000000000000  RW     0x10
  GNU_RELRO      0x0000000011fd8320 0x0000000011fd8320 0x0000000011fd8320   
                 0x00000000000f0ce0 0x00000000000f0ce0  R      0x1
                                                                              
 Section to Segment mapping:       
  Segment Sections...                                                        
   00                                                        
   01     .interp
   02     .interp .hash .gnu.hash .dynsym .dynstr .gnu.version .gnu.version_r .rela.dyn .rela.plt
   03     .init .plt .plt.got .text .fini                                               
   04     .rodata .eh_frame_hdr .eh_frame .gcc_except_table                   
   05     .tdata .init_array .fini_array .data.rel.ro .dynamic .got .data .bss
   06     .dynamic                                                          
   07     .tdata .tbss                                                      
   08     .eh_frame_hdr         
   09                                                                
   10     .tdata .init_array .fini_array .data.rel.ro .dynamic .got            
```
I'll upstream those changes instead of vendoring patches here.
