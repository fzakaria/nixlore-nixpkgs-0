From: "kagurazaka-ayano" <kagurazaka-ayano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onnxruntime-1.24.4
Date: Wed, 06 May 2026 21:00:41 +0000
Message-ID: <517434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517434
X-GitHub-Login: kagurazaka-ayano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

When building with cuda on in nixpkgs this will always trigger oom when build progress reaches 92% ish but system memory is not full yet (used 35G/62G)

This is triggered only if `config.cudaSupport = true;` is specified for nixpkgs.

minimal reproducable flake:
```nix
{
  description = "Reproducing onnxruntime build oom failure";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
  in {
    devShells."${system}".default = let
      pkgs = import nixpkgs {
        inherit system;
        config = {
          cudaSupport = true;
          allowUnfree = true;
        };
      };
    in
      pkgs.mkShell {
        packages = with pkgs; [
          onnxruntime
        ];
      };
  };
}
```
flake.lock:
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1777954456,
        "narHash": "sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9+hrDTkDU=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "549bd84d6279f9852cae6225e372cc67fb91a4c1",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}

```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
It's being killed by oom killer so relavent dmesg:

[ 3321.947968] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[ 3321.947977] CPU: 3 UID: 0 PID: 164 Comm: kswapd0 Tainted: P           O        7.0.1-cachyos #1-NixOS PREEMPT(full)  999bede0f4c003c0428c5257543821e28d3ef93e
[ 3321.947980] Tainted: [P]=PROPRIETARY_MODULE, [O]=OOT_MODULE
[ 3321.947981] Hardware name: ASRock B760 Pro RS WiFi White/B760 Pro RS WiFi White, BIOS 1.01 05/21/2024
[ 3321.947982] Call Trace:
[ 3321.947984]  <TASK>
[ 3321.947987]  dump_stack_lvl+0x5d/0x80
[ 3321.947991]  dump_header+0x43/0x1b3
[ 3321.947993]  oom_kill_process.cold+0x8/0x87
[ 3321.947995]  out_of_memory+0x217/0x620
[ 3321.947998]  balance_pgdat+0x8fd/0xd70
[ 3321.948002]  ? timer_delete_sync+0xaf/0xc0
[ 3321.948004]  ? prepare_to_wait+0xae/0xe0
[ 3321.948006]  kswapd+0x1ef/0x480
[ 3321.948007]  ? __pfx_autoremove_wake_function+0x10/0x10
[ 3321.948009]  ? __pfx_kswapd+0x10/0x10
[ 3321.948010]  kthread+0xe3/0x120
[ 3321.948012]  ? __pfx_kthread+0x10/0x10
[ 3321.948014]  ret_from_fork+0x2aa/0x340
[ 3321.948016]  ? __pfx_kthread+0x10/0x10
[ 3321.948017]  ret_from_fork_asm+0x1a/0x30
[ 3321.948020]  </TASK>
[ 3321.948021] Mem-Info:
[ 3321.948025] active_anon:4007405 inactive_anon:3726106 isolated_anon:0
                active_file:5222 inactive_file:15432 isolated_file:0
                unevictable:25200 dirty:0 writeback:0
                slab_reclaimable:98091 slab_unreclaimable:83641
                mapped:52164 shmem:9803 pagetables:32029
                sec_pagetables:257 bounce:0
                kernel_misc_reclaimable:0
                free:8161140 free_pcp:35073 free_cma:0
[ 3321.948028] Node 0 active_anon:16029620kB inactive_anon:14904424kB active_file:20888kB inactive_file:61728kB unevictable:100800kB isolated(anon):0kB isolated(file):0kB mapped:208656kB dirty:0kB writeback:0kB shmem:39212kB shmem_thp:4096kB shmem_pmdmapped:4096kB anon_thp:20105216kB kernel_stack:18000kB pagetables:128116kB sec_pagetables:1028kB all_unreclaimable? no Balloon:0kB
[ 3321.948031] Node 0 DMA free:11268kB boost:0kB min:12kB low:24kB high:36kB reserved_highatomic:0KB free_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB zspages:0kB present:15992kB managed:15364kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
[ 3321.948035] lowmem_reserve[]: 0 1538 64103 64103 64103
[ 3321.948038] Node 0 DMA32 free:250168kB boost:0kB min:1568kB low:3092kB high:4616kB reserved_highatomic:0KB free_highatomic:0KB active_anon:797644kB inactive_anon:494920kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB zspages:0kB present:1641404kB managed:1575592kB mlocked:0kB bounce:0kB free_pcp:28828kB local_pcp:0kB free_cma:0kB
[ 3321.948041] lowmem_reserve[]: 0 0 62564 62564 62564
[ 3321.948044] Node 0 Normal free:32383124kB boost:0kB min:65996kB low:130052kB high:194108kB reserved_highatomic:0KB free_highatomic:0KB active_anon:15231856kB inactive_anon:14409504kB active_file:20888kB inactive_file:61728kB unevictable:100800kB writepending:0kB zspages:0kB present:65273856kB managed:64065976kB mlocked:0kB bounce:0kB free_pcp:111440kB local_pcp:8kB free_cma:0kB
[ 3321.948047] lowmem_reserve[]: 0 0 0 0 0
[ 3321.948049] Node 0 DMA: 1*4kB (U) 0*8kB 0*16kB 0*32kB 0*64kB 0*128kB 0*256kB 0*512kB 1*1024kB (U) 1*2048kB (M) 2*4096kB (M) = 11268kB
[ 3321.948057] Node 0 DMA32: 472*4kB (UM) 363*8kB (M) 278*16kB (M) 175*32kB (M) 77*64kB (M) 56*128kB (M) 38*256kB (M) 27*512kB (M) 23*1024kB (M) 0*2048kB 43*4096kB (M) = 250168kB
[ 3321.948066] Node 0 Normal: 4236*4kB (UME) 121904*8kB (UME) 160867*16kB (UME) 152537*32kB (UME) 85954*64kB (UME) 50832*128kB (UME) 22161*256kB (UME) 8922*512kB (UME) 1646*1024kB (UME) 0*2048kB 0*4096kB = 32381568kB
[ 3321.948075] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
[ 3321.948077] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
[ 3321.948077] 55338 total pagecache pages
[ 3321.948078] 0 pages in swap cache
[ 3321.948079] Free swap  = 0kB
[ 3321.948079] Total swap = 0kB
[ 3321.948080] 16732813 pages RAM
[ 3321.948080] 0 pages HighMem/MovableOnly
[ 3321.948081] 318580 pages reserved
[ 3321.948081] 0 pages cma reserved
[ 3321.948082] 0 pages hwpoisoned
[ 3321.949120] Memory allocations (profiling is currently turned on):
[ 3321.949124]     20.6 GiB   453394 mm/huge_memory.c:1267 func:vma_alloc_anon_folio_pmd
[ 3321.949127]     8.37 GiB  2193732 mm/memory.c:1204 func:folio_prealloc
[ 3321.949128]      674 MiB    44952 mm/slub.c:3292 func:alloc_slab_page
[ 3321.949130]      340 MiB     7346 mm/khugepaged.c:1058 func:alloc_charge_folio
[ 3321.949131]      232 MiB    40456 nvidia/nv-vm.c:523 [nvidia] func:nv_alloc_system_pages
[ 3321.949133]      199 MiB    51056 mm/memory.c:1206 func:folio_prealloc
[ 3321.949134]      170 MiB      860 kernel/dma/direct.c:141 func:__dma_direct_alloc_pages
[ 3321.949136]      148 MiB    38567 mm/execmem.c:41 func:execmem_vmalloc
[ 3321.949138]      124 MiB    31808 mm/page_ext.c:275 func:alloc_page_ext
[ 3321.949139]      102 MiB    25986 mm/filemap.c:2012 func:__filemap_get_folio_mpol
[ 3321.949140] Memory cgroup min protection 0kB -- low protection 0kB
[ 3321.949141] Tasks state (memory values in pages):
[ 3321.949142] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[ 3321.949165] [    896]     0   896     3981      298      256       42         0    69632        0             0 systemd-tty-ask
[ 3321.949169] [    897]     0   897    18765      498      428       68         2   167936        0          -250 systemd-journal
[ 3321.949172] [    899]   992   899     4124      318      271       47         0    73728        0          -900 systemd-oomd
[ 3321.949175] [    930]   154   930    24152      390      344       46         0   102400        0             0 systemd-timesyn
[ 3321.949178] [    934]     0   934    11128     1425     1341       84         0   110592        0         -1000 systemd-udevd
[ 3321.949186] [   1261]     0  1261    21876      117       73       44         0    61440        0             0 mount.envfs
[ 3321.949191] [   1317]   271  1317     1902      151      108       43         0    53248        0             0 rpcbind
[ 3321.949193] [   1379]     4  1379     4734      982      428       42       512    73728        0          -900 dbus-broker-lau
[ 3321.949196] [   1381]     4  1381     1449      570      525       45         0    57344        0          -900 dbus-broker
[ 3321.949199] [   1384]     0  1384      677       89       45       44         0    45056        0             0 acpid
[ 3321.949201] [   1385]     0  1385     3340      296      239       57         0    69632        0             0 bluetoothd
[ 3321.949204] [   1386]     0  1386    18289      113       71       42         0    73728        0             0 .clash-verge-se
[ 3321.949206] [   1422]     0  1422     5061      448      396       52         0    90112        0             0 systemd-logind
[ 3321.949209] [   1491]   990  1491     4809      543      496       47         0    81920        0             0 wpa_supplicant
[ 3321.949211] [   1506]     0  1506    84989     1082     1016       66         0   155648        0             0 NetworkManager
[ 3321.949214] [   1600]     0  1600    12020     3667     3607       60         0   131072        0             0 .cpupower-gui-h
[ 3321.949216] [   1601]     0  1601   158953     2094     2025       69         0   237568        0             0 nix-daemon
[ 3321.949219] [   1712]    28  1712    95839      810      733       77         0   122880        0             0 polkitd
[ 3321.949222] [   2327]     0  2327   145376    10971    10912       59         0   274432        0             0 .coolercontrold
[ 3321.949225] [   2329] 64642  2329   429629     6350     6277       73         0  1011712        0             0 next-server (v1
[ 3321.949228] [   2332] 61547  2332   453763     3372     3331       41         0   299008        0             0 .ollama-wrapped
[ 3321.949230] [   2356]     0  2356     3065      353      311       42         0    69632        0         -1000 sshd
[ 3321.949232] [   2359]  1000  2359   447512     2918     2875       43         0   241664        0             0 syncthing
[ 3321.949235] [   2368]     0  2368    52485     5079     4979      100         0   163840        0             0 .tuned-wrapped
[ 3321.949238] [   2402]   277  2402     9307     1418     1350       68         0   114688        0             0 aria2c
[ 3321.949240] [   2483]  1000  2483   803601    30047    29998       49         0   655360        0             0 syncthing
[ 3321.949243] [   2676]     0  2676    51832     4283     4183      100         0   163840        0             0 .tuned-ppd-wrap
[ 3321.949245] [   2880]     0  2880    80584      982      912       70         0   122880        0             0 upowerd
[ 3321.949249] [   3605]     0  3605    41239      792      728       60         4   167936        0             0 sddm
[ 3321.949252] [   3771]   994  3771     5647      107       58       49         0    69632        0             0 rtkit-daemon
[ 3321.949255] [   3861]   997  3861   460798    10966    10884       82         0   356352        0             0 .geoclue-wrappe
[ 3321.949257] [   3864]     0  3864   342764    11824    11822        2         0   315392        0             0 .tailscaled-wra
[ 3321.949259] [   3901]   326  3901    77277      204      144       60         0   102400        0             0 .agent-wrapped
[ 3321.949261] [   3902]     0  3902    98603      703      643       60         0   135168        0             0 ModemManager
[ 3321.949265] [   4123]   326  4123    75457    20019    19977       42         0   274432        0             0 automatic-timez
[ 3321.949267] [   4543]   995  4543   173549      623      557       66         0   172032        0             0 nsncd
[ 3321.949270] [   4571]     0  4571     1174      130       89       41         0    53248        0             0 rpc.statd
[ 3321.949274] [   4647]     0  4647    24590      803      737       60         6   163840        0             0 sddm-helper
[ 3321.949276] [   4655]  1000  4655     5959      814      742       72         0    90112        0           100 systemd
[ 3321.949278] [   4657]  1000  4657     6863      524      491       33         0    94208        0           100 (sd-pam)
[ 3321.949281] [   4668]  1000  4668   362816     5508     5403      105         0   851968        0           200 http-server
[ 3321.949283] [   4669]  1000  4669   383345     2270     2229       41         0   167936        0           200 rootlesskit
[ 3321.949286] [   4670]  1000  4670    24751      289      229       60         0    90112        0           200 .gcr-ssh-agent-
[ 3321.949288] [   4671]  1000  4671    77279      212      152       60         0   106496        0           200 .agent-wrapped
[ 3321.949290] [   4681]  1000  4681    45385      328      263       65         0   106496        0             0 .gnome-keyring-
[ 3321.949293] [   4689]  1000  4689     2202      652       98       42       512    57344        0           200 dbus-broker-lau
[ 3321.949295] [   4690]  1000  4690     1740      159      117       42         0    53248        0             0 niri-session
[ 3321.949298] [   4710]  1000  4710     1200      312      263       49         0    53248        0           200 dbus-broker
[ 3321.949300] [   4711]  1000  4711   366833     1244     1203       41         0   155648        0           200 exe
[ 3321.949303] [   4767]  1000  4767     1331      138       76       62         0    53248        0           200 slirp4netns
[ 3321.949306] [   4789]  1000  4789   785373    10715    10666       49         0   745472        0           200 dockerd
[ 3321.949308] [   4818]  1000  4818     4867      312      271       41         0    81920        0             0 systemctl
[ 3321.949311] [   4820]  1000  4820   522164    43283    14396    28679       208   823296        0           200 niri
[ 3321.949313] [   4821]  1000  4821    36258     4768     4687       81         0   155648        0           200 openrazer-daemo
[ 3321.949316] [   4830]  1000  4830 68581667     8600     5941       72      2587   532480        0           200 OpenTabletDrive
[ 3321.949318] [   4833]  1000  4833   531931     5763     5711       44         8   385024        0           200 containerd
[ 3321.949321] [   5124]  1000  5124   171942     6963     6869       84        10   299008        0           200 .blueman-applet
[ 3321.949324] [   5129]  1000  5129      715       89       40       49         0    49152        0           200 wl-paste
[ 3321.949327] [   5151]  1000  5151   215378     8076     7946       98        32   692224        0           200 .fcitx5-wrapped
[ 3321.949329] [   5152]  1000  5152   130874     2270     2206       60         4   282624        0           200 .polkit-kde-aut
[ 3321.949332] [   5162]  1000  5162   145882     2263     2166       87        10   237568        0           200 .nm-applet-wrap
[ 3321.949335] [   5187]  1000  5187   175501     1046      947       98         1   188416        0           200 .xdg-desktop-po
[ 3321.949337] [   5194]  1000  5194    19381      227      185       42         0    73728        0           200 .xwayland-satel
[ 3321.949340] [   5200]  1000  5200    94301     6164     4750     1400        14   221184        0           200 Xwayland
[ 3321.949342] [   5218]  1000  5218    77470      208      148       60         0   114688        0           200 .xdg-permission
[ 3321.949344] [   5244]  1000  5244    78057      275      215       60         0   106496        0           200 .gvfsd-wrapped
[ 3321.949347] [   5251]  1000  5251   153642      269      192       77         0   155648        0           200 .xdg-document-p
[ 3321.949349] [   5257]  1000  5257    99405      266      202       64         0   126976        0           200 .gvfsd-fuse-wra
[ 3321.949352] [   5266]  1000  5266      674       70       28       42         0    49152        0           200 fusermount3
[ 3321.949354] [   5276]  1000  5276   123896     1941     1863       68        10   188416        0           200 .xdg-desktop-po
[ 3321.949357] [   5305]  1000  5305    32722     1749     1668       72         9   135168        0           200 pipewire
[ 3321.949359] [   5307]  1000  5307   181360     2292     2204       84         4   229376        0           200 wireplumber
[ 3321.949362] [   5330]  1000  5330    47541     2209     2131       78         0   118784        0           200 pipewire-pulse
[ 3321.949364] [   5332]  1000  5332   130852     5050     4893      147        10   241664        0           200 .blueman-tray-w
[ 3321.949367] [   5334]  1000  5334   841224    10625    10519       96        10   372736        0           200 polychromatic-t
[ 3321.949370] [   5336]  1000  5336    12416      242      185       57         0    94208        0           200 obexd
[ 3321.949372] [   6327]  1000  6327   217015    18990    16195     2596       199   589824        0           200 .kitty-wrapped
[ 3321.949375] [   6974]  1000  6974   321463     2423     2421        2         0   155648        0           200 kitten
[ 3321.949377] [   6979]  1000  6979     3767     1492     1441       51         0    69632        0           200 zsh
[ 3321.949380] [   7212]  1000  7212     3453     1174     1142       32         0    65536        0           200 zsh
[ 3321.949382] [   7213]  1000  7213     3449     1196     1140       56         0    65536        0           200 zsh
[ 3321.949385] [   7216]  1000  7216     3510     1213     1179       34         0    65536        0           200 zsh
[ 3321.949387] [   7221]  1000  7221    67539      204      135       69         0   192512        0           200 gitstatusd
[ 3321.949391] [  27600]  1000 27600     4082      721      385      336         0    73728        0           200 nvim
[ 3321.949393] [  27601]  1000 27601    31156    18408    17809      599         0   249856        0           200 nvim
[ 3321.949396] [  27980]  1000 27980    86996      422      371       51         0   110592        0           200 nil
[ 3321.949399] [  27991]  1000 27991  5923361   185374   185266      108         0 19738624        0           200 node
[ 3321.949402] [  28044]  1000 28044     1999      184      133       51         0    53248        0           200 sh
[ 3321.949404] [  28045]  1000 28045   601157    43889    38629     5249        11   909312        0           200 .neovide-wrappe
[ 3321.949406] [  28072]  1000 28072   101559    23965    23576      389         0   307200        0           200 nvim
[ 3321.949409] [  28089]  1000 28089    96889     9821     9770       51         0   196608        0           200 nil
[ 3321.949411] [  28104]  1000 28104  5912544   175992   175884      108         0 18563072        0           200 node
[ 3321.949414] [  28776]  1000 28776     3701     1426     1373       53         0    69632        0           200 zsh
[ 3321.949416] [  28799]  1000 28799     2927      652      611       41         0    61440        0           200 zsh
[ 3321.949418] [  28832]  1000 28832     3512     1224     1185       39         0    65536        0           200 zsh
[ 3321.949421] [  28833]  1000 28833     3508     1245     1184       61         0    65536        0           200 zsh
[ 3321.949423] [  28835]  1000 28835    67539      214      135       79         0   192512        0           200 gitstatusd
[ 3321.949426] [  30242]  1000 30242   257032     5374     5266      108         0   950272        0           200 node
[ 3321.949428] [  30243]  1000 30243   261178    11372    11264      108         0  1286144        0           200 node
[ 3321.949431] [  30312]  1000 30312     3664     1446     1362       84         0    69632        0           200 zsh
[ 3321.949434] [  30373]  1000 30373     3455     1180     1141       39         0    65536        0           200 zsh
[ 3321.949437] [  30374]  1000 30374     3451     1200     1139       61         0    65536        0           200 zsh
[ 3321.949439] [  30377]  1000 30377     3511     1219     1178       41         0    65536        0           200 zsh
[ 3321.949441] [  30382]  1000 30382   548084      592      450      142         0   344064        0           200 gitstatusd
[ 3321.949444] [  31602]  1000 31602     2001      212      161       51         0    53248        0           200 sh
[ 3321.949446] [  31603]  1000 31603   308502     1260     1192       68         0   143360        0           200 fzf
[ 3321.949449] [  31735]  1000 31735      717       77       41       36         0    49152        0           200 .wl-copy-wrappe
[ 3321.949453] [  34869]  1000 34869   186945    37685    37562      123         0   536576        0           200 nix
[ 3321.949455] [  34887]     0 34887   551165     3214     3138       76         0   339968        0             0 nix-daemon
[ 3321.949458] [  34935] 30001 34935     1219      425      374       51         0    36864        0             0 bash
[ 3321.949461] [  36229]  1000 36229   161915    18596    15673     2724       199   499712        0           200 .kitty-wrapped
[ 3321.949464] [  36305]  1000 36305   337801     2999     2997        2         0   163840        0           200 kitten
[ 3321.949466] [  36314]  1000 36314     3783     1552     1470       82         0    77824        0           200 zsh
[ 3321.949469] [  36466]  1000 36466     3453     1181     1142       39         0    69632        0           200 zsh
[ 3321.949472] [  36467]  1000 36467     3449     1201     1140       61         0    69632        0           200 zsh
[ 3321.949474] [  36470]  1000 36470     3509     1220     1179       41         0    69632        0           200 zsh
[ 3321.949477] [  36475]  1000 36475    67539      214      135       79         0   200704        0           200 gitstatusd
[ 3321.949479] [  38307] 30001 38307     1708     1084     1033       51         0    40960        0             0 make
[ 3321.949482] [  38311] 30001 38311     1071      445      394       51         0    36864        0             0 make
[ 3321.949484] [  40556] 30001 40556     1930     1290     1235       55         0    45056        0             0 make
[ 3321.949487] [  42760] 30001 42760     7859      227      174       53         0    53248        0             0 .nvcc-wrapped
[ 3321.949490] [  48293] 30001 48293     7858      247      192       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949492] [  48301] 30001 48301     7858      251      192       59         0    53248        0             0 .nvcc-wrapped
[ 3321.949495] [  48425] 30001 48425     7858      247      192       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949497] [  48998] 30001 48998     7860      250      195       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949500] [  49013] 30001 49013     7859      249      194       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949502] [  49038] 30001 49038     7860      254      195       59         0    53248        0             0 .nvcc-wrapped
[ 3321.949504] [  49044] 30001 49044     7860      258      194       64         0    53248        0             0 .nvcc-wrapped
[ 3321.949507] [  49344] 30001 49344     7860      250      195       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949509] [  49390] 30001 49390     7859      249      194       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949512] [  49479] 30001 49479     7860      250      195       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949514] [  49512] 30001 49512     7860      249      194       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949517] [  50013]  1000 50013    29531     1247     1178       69         0   106496        0           200 speech-dispatch
[ 3321.949520] [  50027]  1000 50027     4015     2478     2416       62         0    73728        0           200 sd_pico
[ 3321.949522] [  50031]  1000 50031     4699      225      163       62         0    81920        0           200 sd_flite
[ 3321.949525] [  50141]  1000 50141     6146     1020      935       85         0    86016        0           200 sd_espeak-ng
[ 3321.949527] [  50142]  1000 50142    24331      296      231       64         1    90112        0           200 sd_dummy
[ 3321.949530] [  50146]  1000 50146     6171     1020      934       86         0    86016        0           200 sd_espeak-ng
[ 3321.949533] [  50987] 30001 50987     7860      254      195       59         0    53248        0             0 .nvcc-wrapped
[ 3321.949535] [  51235] 30001 51235     7860      258      194       64         0    53248        0             0 .nvcc-wrapped
[ 3321.949537] [  51252] 30001 51252     7860      251      195       56         0    53248        0             0 .nvcc-wrapped
[ 3321.949540] [  51313] 30001 51313     7859      249      194       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949542] [  51496] 30001 51496     7860      250      195       55         0    53248        0             0 .nvcc-wrapped
[ 3321.949544] [  51500] 30001 51500     7860      258      194       64         0    53248        0             0 .nvcc-wrapped
[ 3321.949547] [  51802] 30001 51802   377964    59661    57502     2159         0  1196032        0             0 cicc
[ 3321.949549] [  51843] 30001 51843  1324708   127814   125595     2219         0  3534848        0             0 cicc
[ 3321.949551] [  51872] 30001 51872  1324708   290417   288356     2061         0  4018176        0             0 cicc
[ 3321.949554] [  51876] 30001 51876     7860      257      195       62         0    53248        0             0 .nvcc-wrapped
[ 3321.949556] [  51904] 30001 51904   961697   143716   142524     1192         0  2969600        0             0 cicc
[ 3321.949558] [  51926] 30001 51926     1445      129       69       60         0    36864        0             0 g++
[ 3321.949560] [  51927] 30001 51927   477081   433102   430520     2582         0  3579904        0             0 cc1plus
[ 3321.949562] [  51932] 30001 51932     7859      256      194       62         0    53248        0             0 .nvcc-wrapped
[ 3321.949565] [  51940] 30001 51940   928932   755453   754429     1024         0  6258688        0             0 cicc
[ 3321.949567] [  51963] 30001 51963   797860   697876   696852     1024         0  5787648        0             0 cicc
[ 3321.949569] [  51966] 30001 51966   928932   770386   769346     1040         0  6361088        0             0 cicc
[ 3321.949571] [  51968] 30001 51968   797859   710933   709910     1023         0  5890048        0             0 cicc
[ 3321.949574] [  51971] 30001 51971   377964    85786    83888     1898         0  1409024        0             0 cicc
[ 3321.949576] [  52004] 30001 52004   681124   558881   557858     1023         0  4681728        0             0 cicc
[ 3321.949578] [  52005] 30001 52005   681118   561166   560144     1022         0  4694016        0             0 cicc
[ 3321.949580] [  52019] 30001 52019   681123   574226   573204     1022         0  4800512        0             0 cicc
[ 3321.949583] [  52038] 30001 52038   500894   420973   419910     1063         0  3551232        0             0 cicc
[ 3321.949587] [  52045] 30001 52045   500899   389175   388089     1086         0  3297280        0             0 cicc
[ 3321.949590] [  52046] 30001 52046    54059    45730    44424     1306         0   458752        0             0 ptxas
[ 3321.949592] [  52048] 30001 52048    60537    50862    49715     1147         0   507904        0             0 ptxas
[ 3321.949595] [  52049] 30001 52049    47828    39120    37799     1321         0   405504        0             0 ptxas
[ 3321.949597] [  52050] 30001 52050   255123   172272   170936     1336         0  1568768        0             0 cicc
[ 3321.949599] [  52052] 30001 52052     1445      160       69       91         0    36864        0             0 g++
[ 3321.949601] [  52053] 30001 52053    87411    69173    66840     2333         0   659456        0             0 cc1plus
[ 3321.949602] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/user@1000.service/app.slice/kitty-6327-0.scope,task=node,pid=27991,uid=1000
[ 3321.949657] Out of memory: Killed process 27991 (node) total-vm:23693444kB, anon-rss:741064kB, file-rss:432kB, shmem-rss:0kB, UID:1000 pgtables:19276kB oom_score_adj:200
[ 3322.934069] kswapd0 invoked oom-killer: gfp_mask=0xcc0(GFP_KERNEL), order=0, oom_score_adj=0
[ 3322.934078] CPU: 8 UID: 0 PID: 164 Comm: kswapd0 Tainted: P           O        7.0.1-cachyos #1-NixOS PREEMPT(full)  999bede0f4c003c0428c5257543821e28d3ef93e
[ 3322.934081] Tainted: [P]=PROPRIETARY_MODULE, [O]=OOT_MODULE
[ 3322.934082] Hardware name: ASRock B760 Pro RS WiFi White/B760 Pro RS WiFi White, BIOS 1.01 05/21/2024
[ 3322.934083] Call Trace:
[ 3322.934085]  <TASK>
[ 3322.934088]  dump_stack_lvl+0x5d/0x80
[ 3322.934092]  dump_header+0x43/0x1b3
[ 3322.934095]  oom_kill_process.cold+0x8/0x87
[ 3322.934096]  out_of_memory+0x217/0x620
[ 3322.934099]  balance_pgdat+0x8fd/0xd70
[ 3322.934103]  ? timer_delete_sync+0xaf/0xc0
[ 3322.934105]  ? prepare_to_wait+0xae/0xe0
[ 3322.934107]  kswapd+0x1ef/0x480
[ 3322.934109]  ? __pfx_autoremove_wake_function+0x10/0x10
[ 3322.934110]  ? __pfx_kswapd+0x10/0x10
[ 3322.934111]  kthread+0xe3/0x120
[ 3322.934113]  ? __pfx_kthread+0x10/0x10
[ 3322.934115]  ret_from_fork+0x2aa/0x340
[ 3322.934118]  ? __pfx_kthread+0x10/0x10
[ 3322.934119]  ret_from_fork_asm+0x1a/0x30
[ 3322.934122]  </TASK>
[ 3322.934123] Mem-Info:
[ 3322.934127] active_anon:3544857 inactive_anon:4078092 isolated_anon:0
                active_file:9164 inactive_file:20698 isolated_file:0
                unevictable:25200 dirty:0 writeback:0
                slab_reclaimable:97954 slab_unreclaimable:83518
                mapped:55519 shmem:9803 pagetables:27533
                sec_pagetables:257 bounce:0
                kernel_misc_reclaimable:0
                free:8269979 free_pcp:31748 free_cma:0
[ 3322.934130] Node 0 active_anon:14179428kB inactive_anon:16312368kB active_file:36656kB inactive_file:82792kB unevictable:100800kB isolated(anon):0kB isolated(file):0kB mapped:222076kB dirty:0kB writeback:0kB shmem:39212kB shmem_thp:4096kB shmem_pmdmapped:4096kB anon_thp:19988480kB kernel_stack:17840kB pagetables:110132kB sec_pagetables:1028kB all_unreclaimable? no Balloon:0kB
[ 3322.934133] Node 0 DMA free:11268kB boost:0kB min:12kB low:24kB high:36kB reserved_highatomic:0KB free_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB zspages:0kB present:15992kB managed:15364kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
[ 3322.934137] lowmem_reserve[]: 0 1538 64103 64103 64103
[ 3322.934140] Node 0 DMA32 free:253596kB boost:0kB min:1568kB low:3092kB high:4616kB reserved_highatomic:0KB free_highatomic:0KB active_anon:785440kB inactive_anon:513104kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB zspages:0kB present:1641404kB managed:1575592kB mlocked:0kB bounce:0kB free_pcp:19412kB local_pcp:0kB free_cma:0kB
[ 3322.934143] lowmem_reserve[]: 0 0 62564 62564 62564
[ 3322.934146] Node 0 Normal free:32815052kB boost:0kB min:65996kB low:130052kB high:194108kB reserved_highatomic:0KB free_highatomic:0KB active_anon:13394144kB inactive_anon:15799264kB active_file:36656kB inactive_file:82792kB unevictable:100800kB writepending:0kB zspages:0kB present:65273856kB managed:64065976kB mlocked:0kB bounce:0kB free_pcp:107528kB local_pcp:792kB free_cma:0kB
[ 3322.934149] lowmem_reserve[]: 0 0 0 0 0
[ 3322.934152] Node 0 DMA: 1*4kB (U) 0*8kB 0*16kB 0*32kB 0*64kB 0*128kB 0*256kB 0*512kB 1*1024kB (U) 1*2048kB (M) 2*4096kB (M) = 11268kB
[ 3322.934160] Node 0 DMA32: 401*4kB (UM) 305*8kB (M) 231*16kB (M) 131*32kB (M) 56*64kB (M) 44*128kB (M) 34*256kB (M) 23*512kB (M) 21*1024kB (M) 7*2048kB (M) 43*4096kB (M) = 253596kB
[ 3322.934170] Node 0 Normal: 3054*4kB (UME) 99214*8kB (UME) 166751*16kB (UME) 155701*32kB (UME) 91472*64kB (UME) 51254*128kB (UME) 22371*256kB (UME) 8867*512kB (UME) 1634*1024kB (UME) 0*2048kB 0*4096kB = 32811192kB
[ 3322.934180] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=1048576kB
[ 3322.934182] Node 0 hugepages_total=0 hugepages_free=0 hugepages_surp=0 hugepages_size=2048kB
[ 3322.934183] 65287 total pagecache pages
[ 3322.934183] 0 pages in swap cache
[ 3322.934184] Free swap  = 0kB
[ 3322.934185] Total swap = 0kB
[ 3322.934186] 16732813 pages RAM
[ 3322.934186] 0 pages HighMem/MovableOnly
[ 3322.934187] 318580 pages reserved
[ 3322.934187] 0 pages cma reserved
[ 3322.934188] 0 pages hwpoisoned
[ 3322.935103] Memory allocations (profiling is currently turned on):
[ 3322.935107]     20.6 GiB   474601 mm/huge_memory.c:1267 func:vma_alloc_anon_folio_pmd
[ 3322.935110]     7.94 GiB  2081797 mm/memory.c:1204 func:folio_prealloc
[ 3322.935111]      673 MiB    44868 mm/slub.c:3292 func:alloc_slab_page
[ 3322.935113]      340 MiB     7346 mm/khugepaged.c:1058 func:alloc_charge_folio
[ 3322.935114]      232 MiB    40456 nvidia/nv-vm.c:523 [nvidia] func:nv_alloc_system_pages
[ 3322.935116]      198 MiB    50682 mm/memory.c:1206 func:folio_prealloc
[ 3322.935118]      170 MiB      860 kernel/dma/direct.c:141 func:__dma_direct_alloc_pages
[ 3322.935119]      148 MiB    38567 mm/execmem.c:41 func:execmem_vmalloc
[ 3322.935121]      124 MiB    31808 mm/page_ext.c:275 func:alloc_page_ext
[ 3322.935122]      118 MiB    29590 mm/readahead.c:189 func:ractl_alloc_folio
[ 3322.935123] Memory cgroup min protection 0kB -- low protection 0kB
[ 3322.935124] Tasks state (memory values in pages):
[ 3322.935125] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[ 3322.935148] [    896]     0   896     3981      297      256       41         0    69632        0             0 systemd-tty-ask
[ 3322.935152] [    897]     0   897    18765      526      428       96         2   167936        0          -250 systemd-journal
[ 3322.935156] [    899]   992   899     4124      342      271       71         0    73728        0          -900 systemd-oomd
[ 3322.935159] [    930]   154   930    24152      389      344       45         0   102400        0             0 systemd-timesyn
[ 3322.935162] [    934]     0   934    11128     1413     1341       72         0   110592        0         -1000 systemd-udevd
[ 3322.935171] [   1261]     0  1261    21876      116       73       43         0    61440        0             0 mount.envfs
[ 3322.935176] [   1317]   271  1317     1902      150      108       42         0    53248        0             0 rpcbind
[ 3322.935179] [   1379]     4  1379     4734      981      428       41       512    73728        0          -900 dbus-broker-lau
[ 3322.935182] [   1381]     4  1381     1449      581      525       56         0    57344        0          -900 dbus-broker
[ 3322.935185] [   1384]     0  1384      677       88       45       43         0    45056        0             0 acpid
[ 3322.935188] [   1385]     0  1385     3340      295      239       56         0    69632        0             0 bluetoothd
[ 3322.935191] [   1386]     0  1386    18289      112       71       41         0    73728        0             0 .clash-verge-se
[ 3322.935193] [   1422]     0  1422     5061      447      396       51         0    90112        0             0 systemd-logind
[ 3322.935196] [   1491]   990  1491     4809      541      496       45         0    81920        0             0 wpa_supplicant
[ 3322.935198] [   1506]     0  1506    84989     1117     1016      101         0   155648        0             0 NetworkManager
[ 3322.935201] [   1600]     0  1600    12020     3666     3607       59         0   131072        0             0 .cpupower-gui-h
[ 3322.935204] [   1601]     0  1601   158953     2093     2025       68         0   237568        0             0 nix-daemon
[ 3322.935207] [   1712]    28  1712    95839      832      733       99         0   122880        0             0 polkitd
[ 3322.935211] [   2327]     0  2327   145376    10987    10912       75         0   274432        0             0 .coolercontrold
[ 3322.935214] [   2329] 64642  2329   429629     6349     6277       72         0  1011712        0             0 next-server (v1
[ 3322.935217] [   2332] 61547  2332   453763     3371     3331       40         0   299008        0             0 .ollama-wrapped
[ 3322.935220] [   2356]     0  2356     3065      352      311       41         0    69632        0         -1000 sshd
[ 3322.935222] [   2359]  1000  2359   447512     2917     2875       42         0   241664        0             0 syncthing
[ 3322.935225] [   2368]     0  2368    52485     5083     4979      104         0   163840        0             0 .tuned-wrapped
[ 3322.935228] [   2402]   277  2402     9307     1431     1350       81         0   114688        0             0 aria2c
[ 3322.935231] [   2483]  1000  2483   803601    30264    29998      266         0   655360        0             0 syncthing
[ 3322.935235] [   2676]     0  2676    51832     4287     4183      104         0   163840        0             0 .tuned-ppd-wrap
[ 3322.935238] [   2880]     0  2880    80584      980      912       68         0   122880        0             0 upowerd
[ 3322.935242] [   3605]     0  3605    41239      791      728       59         4   167936        0             0 sddm
[ 3322.935245] [   3771]   994  3771     5647      106       58       48         0    69632        0             0 rtkit-daemon
[ 3322.935249] [   3861]   997  3861   460798    10962    10884       78         0   356352        0             0 .geoclue-wrappe
[ 3322.935252] [   3864]     0  3864   342764    11824    11822        2         0   315392        0             0 .tailscaled-wra
[ 3322.935255] [   3901]   326  3901    77277      203      144       59         0   102400        0             0 .agent-wrapped
[ 3322.935257] [   3902]     0  3902    98603      702      643       59         0   135168        0             0 ModemManager
[ 3322.935260] [   4123]   326  4123    75457    20018    19977       41         0   274432        0             0 automatic-timez
[ 3322.935264] [   4543]   995  4543   173549      647      557       90         0   172032        0             0 nsncd
[ 3322.935266] [   4571]     0  4571     1174      129       89       40         0    53248        0             0 rpc.statd
[ 3322.935270] [   4647]     0  4647    24590      802      737       59         6   163840        0             0 sddm-helper
[ 3322.935273] [   4655]  1000  4655     5959      838      742       96         0    90112        0           100 systemd
[ 3322.935276] [   4657]  1000  4657     6863      523      491       32         0    94208        0           100 (sd-pam)
[ 3322.935278] [   4668]  1000  4668   362816     5507     5403      104         0   851968        0           200 http-server
[ 3322.935281] [   4669]  1000  4669   383345     2269     2229       40         0   167936        0           200 rootlesskit
[ 3322.935284] [   4670]  1000  4670    24751      288      229       59         0    90112        0           200 .gcr-ssh-agent-
[ 3322.935287] [   4671]  1000  4671    77279      211      152       59         0   106496        0           200 .agent-wrapped
[ 3322.935290] [   4681]  1000  4681    45385      324      263       61         0   106496        0             0 .gnome-keyring-
[ 3322.935293] [   4689]  1000  4689     2202      651       98       41       512    57344        0           200 dbus-broker-lau
[ 3322.935296] [   4690]  1000  4690     1740      158      117       41         0    53248        0             0 niri-session
[ 3322.935299] [   4710]  1000  4710     1200      310      263       47         0    53248        0           200 dbus-broker
[ 3322.935302] [   4711]  1000  4711   366833     1243     1203       40         0   155648        0           200 exe
[ 3322.935305] [   4767]  1000  4767     1331      154       76       78         0    53248        0           200 slirp4netns
[ 3322.935308] [   4789]  1000  4789   785373    10709    10666       43         0   745472        0           200 dockerd
[ 3322.935311] [   4818]  1000  4818     4867      311      271       40         0    81920        0             0 systemctl
[ 3322.935313] [   4820]  1000  4820   522164    44528    14396    29924       208   823296        0           200 niri
[ 3322.935317] [   4821]  1000  4821    36258     4760     4687       73         0   155648        0           200 openrazer-daemo
[ 3322.935320] [   4830]  1000  4830 68581667     8630     5941      102      2587   532480        0           200 OpenTabletDrive
[ 3322.935323] [   4833]  1000  4833   531931     5799     5711       80         8   385024        0           200 containerd
[ 3322.935327] [   5124]  1000  5124   171942     7030     6869      151        10   299008        0           200 .blueman-applet
[ 3322.935330] [   5129]  1000  5129      715       88       40       48         0    49152        0           200 wl-paste
[ 3322.935332] [   5151]  1000  5151   215378     8074     7946       96        32   692224        0           200 .fcitx5-wrapped
[ 3322.935335] [   5152]  1000  5152   130874     2269     2206       59         4   282624        0           200 .polkit-kde-aut
[ 3322.935338] [   5162]  1000  5162   145882     2314     2166      138        10   237568        0           200 .nm-applet-wrap
[ 3322.935341] [   5187]  1000  5187   175501     1037      947       89         1   188416        0           200 .xdg-desktop-po
[ 3322.935344] [   5194]  1000  5194    19381      226      185       41         0    73728        0           200 .xwayland-satel
[ 3322.935347] [   5200]  1000  5200    94301     6163     4750     1399        14   221184        0           200 Xwayland
[ 3322.935350] [   5218]  1000  5218    77470      207      148       59         0   114688        0           200 .xdg-permission
[ 3322.935353] [   5244]  1000  5244    78057      274      215       59         0   106496        0           200 .gvfsd-wrapped
[ 3322.935355] [   5251]  1000  5251   153642      264      192       72         0   155648        0           200 .xdg-document-p
[ 3322.935358] [   5257]  1000  5257    99405      265      202       63         0   126976        0           200 .gvfsd-fuse-wra
[ 3322.935361] [   5266]  1000  5266      674       69       28       41         0    49152        0           200 fusermount3
[ 3322.935363] [   5276]  1000  5276   123896     1939     1863       66        10   188416        0           200 .xdg-desktop-po
[ 3322.935366] [   5305]  1000  5305    32722     1748     1668       71         9   135168        0           200 pipewire
[ 3322.935369] [   5307]  1000  5307   181360     2289     2204       81         4   229376        0           200 wireplumber
[ 3322.935372] [   5330]  1000  5330    47541     2207     2131       76         0   118784        0           200 pipewire-pulse
[ 3322.935375] [   5332]  1000  5332   130852     5045     4893      142        10   241664        0           200 .blueman-tray-w
[ 3322.935378] [   5334]  1000  5334   841224    10616    10519       87        10   372736        0           200 polychromatic-t
[ 3322.935380] [   5336]  1000  5336    12416      241      185       56         0    94208        0           200 obexd
[ 3322.935383] [   6327]  1000  6327   217015    19775    16195     3381       199   589824        0           200 .kitty-wrapped
[ 3322.935386] [   6974]  1000  6974   321463     2423     2421        2         0   155648        0           200 kitten
[ 3322.935389] [   6979]  1000  6979     3767     1491     1441       50         0    69632        0           200 zsh
[ 3322.935392] [   7212]  1000  7212     3453     1173     1142       31         0    65536        0           200 zsh
[ 3322.935395] [   7213]  1000  7213     3449     1189     1140       49         0    65536        0           200 zsh
[ 3322.935398] [   7216]  1000  7216     3510     1212     1179       33         0    65536        0           200 zsh
[ 3322.935401] [   7221]  1000  7221    67539      202      135       67         0   192512        0           200 gitstatusd
[ 3322.935405] [  27600]  1000 27600     4082      676      385      291         0    73728        0           200 nvim
[ 3322.935408] [  27601]  1000 27601    31156    18724    17812      912         0   249856        0           200 nvim
[ 3322.935411] [  27980]  1000 27980    86996      421      371       50         0   110592        0           200 nil
[ 3322.935414] [  28044]  1000 28044     1999      183      133       50         0    53248        0           200 sh
[ 3322.935417] [  28045]  1000 28045   601157    43907    38629     5267        11   909312        0           200 .neovide-wrappe
[ 3322.935420] [  28072]  1000 28072   101559    24145    23578      567         0   307200        0           200 nvim
[ 3322.935423] [  28089]  1000 28089    96889     9820     9770       50         0   196608        0           200 nil
[ 3322.935426] [  28104]  1000 28104  5912544   175989   175884      105         0 18563072        0           200 node
[ 3322.935429] [  28776]  1000 28776     3701     1425     1373       52         0    69632        0           200 zsh
[ 3322.935432] [  28799]  1000 28799     2927      651      611       40         0    61440        0           200 zsh
[ 3322.935435] [  28832]  1000 28832     3512     1223     1185       38         0    65536        0           200 zsh
[ 3322.935437] [  28833]  1000 28833     3508     1238     1184       54         0    65536        0           200 zsh
[ 3322.935440] [  28835]  1000 28835    67539      213      135       78         0   192512        0           200 gitstatusd
[ 3322.935444] [  30242]  1000 30242   257032     5371     5266      105         0   950272        0           200 node
[ 3322.935446] [  30243]  1000 30243   261178    11369    11264      105         0  1286144        0           200 node
[ 3322.935449] [  30312]  1000 30312     3664     1435     1362       73         0    69632        0           200 zsh
[ 3322.935452] [  30373]  1000 30373     3455     1179     1141       38         0    65536        0           200 zsh
[ 3322.935456] [  30374]  1000 30374     3451     1193     1139       54         0    65536        0           200 zsh
[ 3322.935458] [  30377]  1000 30377     3511     1218     1178       40         0    65536        0           200 zsh
[ 3322.935461] [  30382]  1000 30382   548084      604      450      154         0   344064        0           200 gitstatusd
[ 3322.935464] [  31602]  1000 31602     2001      211      161       50         0    53248        0           200 sh
[ 3322.935467] [  31603]  1000 31603   308502     1225     1192       33         0   143360        0           200 fzf
[ 3322.935470] [  31735]  1000 31735      717       76       41       35         0    49152        0           200 .wl-copy-wrappe
[ 3322.935473] [  34869]  1000 34869   186945    37681    37562      119         0   536576        0           200 nix
[ 3322.935476] [  34887]     0 34887   551165     3343     3138      205         0   339968        0             0 nix-daemon
[ 3322.935479] [  34935] 30001 34935     1219      424      374       50         0    36864        0             0 bash
[ 3322.935482] [  36229]  1000 36229   161915    18578    15673     2706       199   499712        0           200 .kitty-wrapped
[ 3322.935485] [  36305]  1000 36305   337801     2999     2997        2         0   163840        0           200 kitten
[ 3322.935487] [  36314]  1000 36314     3783     1541     1470       71         0    77824        0           200 zsh
[ 3322.935490] [  36466]  1000 36466     3453     1180     1142       38         0    69632        0           200 zsh
[ 3322.935493] [  36467]  1000 36467     3449     1194     1140       54         0    69632        0           200 zsh
[ 3322.935495] [  36470]  1000 36470     3509     1219     1179       40         0    69632        0           200 zsh
[ 3322.935498] [  36475]  1000 36475    67539      212      135       77         0   200704        0           200 gitstatusd
[ 3322.935501] [  38307] 30001 38307     1708     1083     1033       50         0    40960        0             0 make
[ 3322.935503] [  38311] 30001 38311     1071      444      394       50         0    36864        0             0 make
[ 3322.935506] [  40556] 30001 40556     1930     1289     1235       54         0    45056        0             0 make
[ 3322.935509] [  42760] 30001 42760     7859      226      174       52         0    53248        0             0 .nvcc-wrapped
[ 3322.935512] [  48293] 30001 48293     7858      245      192       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935514] [  48301] 30001 48301     7858      246      192       54         0    53248        0             0 .nvcc-wrapped
[ 3322.935517] [  48425] 30001 48425     7858      245      192       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935520] [  48998] 30001 48998     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935522] [  49013] 30001 49013     7859      247      194       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935525] [  49038] 30001 49038     7860      293      195       98         0    53248        0             0 .nvcc-wrapped
[ 3322.935528] [  49044] 30001 49044     7860      250      194       56         0    53248        0             0 .nvcc-wrapped
[ 3322.935531] [  49344] 30001 49344     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935533] [  49390] 30001 49390     7859      247      194       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935536] [  49479] 30001 49479     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935539] [  49512] 30001 49512     7860      247      194       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935542] [  50013]  1000 50013    29531     1245     1178       67         0   106496        0           200 speech-dispatch
[ 3322.935546] [  50027]  1000 50027     4015     2477     2416       61         0    73728        0           200 sd_pico
[ 3322.935549] [  50031]  1000 50031     4699      224      163       61         0    81920        0           200 sd_flite
[ 3322.935551] [  50141]  1000 50141     6146     1019      935       84         0    86016        0           200 sd_espeak-ng
[ 3322.935554] [  50142]  1000 50142    24331      295      231       63         1    90112        0           200 sd_dummy
[ 3322.935557] [  50146]  1000 50146     6171     1019      934       85         0    86016        0           200 sd_espeak-ng
[ 3322.935559] [  50987] 30001 50987     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935563] [  51235] 30001 51235     7860      250      194       56         0    53248        0             0 .nvcc-wrapped
[ 3322.935565] [  51252] 30001 51252     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935568] [  51313] 30001 51313     7859      247      194       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935571] [  51496] 30001 51496     7860      248      195       53         0    53248        0             0 .nvcc-wrapped
[ 3322.935574] [  51500] 30001 51500     7860      250      194       56         0    53248        0             0 .nvcc-wrapped
[ 3322.935576] [  51802] 30001 51802   377964    61895    59099     2796         0  1204224        0             0 cicc
[ 3322.935579] [  51843] 30001 51843  1324708   109655   107352     2303         0  3489792        0             0 cicc
[ 3322.935582] [  51872] 30001 51872  1324708   216721   214094     2627         0  3731456        0             0 cicc
[ 3322.935584] [  51876] 30001 51876     7860      255      195       60         0    53248        0             0 .nvcc-wrapped
[ 3322.935588] [  51904] 30001 51904   961697   127028   124975     2053         0  2813952        0             0 cicc
[ 3322.935590] [  51926] 30001 51926     1445      127       69       58         0    36864        0             0 g++
[ 3322.935593] [  51927] 30001 51927   477109   433100   430548     2552         0  3579904        0             0 cc1plus
[ 3322.935596] [  51932] 30001 51932     7859      254      194       60         0    53248        0             0 .nvcc-wrapped
[ 3322.935598] [  51940] 30001 51940   928932   772309   771271     1038         0  6393856        0             0 cicc
[ 3322.935600] [  51963] 30001 51963   797860   708495   707470     1025         0  5873664        0             0 cicc
[ 3322.935603] [  51966] 30001 51966   928932   782690   781652     1038         0  6463488        0             0 cicc
[ 3322.935605] [  51968] 30001 51968   797859   728029   726991     1038         0  6025216        0             0 cicc
[ 3322.935608] [  51971] 30001 51971   377964    86251    84336     1915         0  1409024        0             0 cicc
[ 3322.935611] [  52004] 30001 52004   681124   571279   570235     1044         0  4784128        0             0 cicc
[ 3322.935613] [  52005] 30001 52005   681121   577946   576926     1020         0  4825088        0             0 cicc
[ 3322.935615] [  52019] 30001 52019   681123   594268   593196     1072         0  4956160        0             0 cicc
[ 3322.935618] [  52038] 30001 52038   582814   441332   440254     1078         0  3719168        0             0 cicc
[ 3322.935622] [  52045] 30001 52045   500899   408115   407045     1070         0  3448832        0             0 cicc
[ 3322.935625] [  52048] 30001 52048    56679    47837    46794     1043         0   475136        0             0 ptxas
[ 3322.935628] [  52049] 30001 52049    47609    38620    37640      980         0   405504        0             0 ptxas
[ 3322.935630] [  52050] 30001 52050   328857   214931   213682     1249         0  1912832        0             0 cicc
[ 3322.935633] [  52052] 30001 52052     1445      148       69       79         0    36864        0             0 g++
[ 3322.935636] [  52053] 30001 52053   107325    88829    86723     2106         0   819200        0             0 cc1plus
[ 3322.935639] [  52054] 30001 52054    42076    21387    19382     2005         0   344064        0             0 cicc
[ 3322.935641] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/user@1000.service/session.slice/niri.service,task=node,pid=28104,uid=1000
[ 3322.935691] Out of memory: Killed process 28104 (node) total-vm:23650176kB, anon-rss:703536kB, file-rss:420kB, shmem-rss:0kB, UID:1000 pgtables:18128kB oom_score_adj:200
```
### Additional context

extra system info:
```
OS: NixOS 26.05 (Yarara) x86_64
Kernel: Linux 7.0.1-cachyos
Init System: systemd 260.1
Shell: zsh 5.9
CPU: Intel(R) Core(TM) i5-14600KF (12+8) @ 5.30 GHz - 36.0°C
GPU: NVIDIA GeForce RTX 4070 Ti SUPER [Discrete]
Memory: 6.23 GiB / 62.62 GiB (10%)
Swap: Disabled
Vulkan: 1.4.312 - NVIDIA [580.142]
OpenGL: 4.6.0 NVIDIA 580.142
OpenCL: 3.0 CUDA 13.0.97
TPM: TPM 2.0 Device
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1-cachyos, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@puffnfresh @ck3d

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517434
