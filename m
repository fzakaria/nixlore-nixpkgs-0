From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 01 Sep 2025 03:48:34 +0000
Message-ID: <436350.c3240777377@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3240777377
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please go via staging since this wants to rebuild rocmPackages.composable_kernel.

Won't be necessary, working to remove that rebuild. Found the reason why it rebuilds:
```
- /nix/store/fzm852l0wma4z44v7wfx9fpddjhncvd0-rocmcxx.drv:{out}
+ /nix/store/gp0hlmpqij9z2snz19w77rwhp3yng3vq-rocmcxx.drv:{out}
• The input derivation named `rocmcxx` differs
  - /nix/store/bigxv0bv6fvlr2kgl1nlckqg2zws3azl-rocmcxx.drv:{out}
  + /nix/store/s7zyd2kg1w1yz8q4iqk2zazzzxzkvbab-rocmcxx.drv:{out}
  • The input derivation named `compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893` differs
    - /nix/store/br1d2ixr376b0agmp78j132fbb5ad057-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893.drv:{dev,out}
    + /nix/store/q858ifvnbsnd90ijjdsfn310w3vrzhxj-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893.drv:{dev,out}
    • The set of input derivation names do not match:
        - llvm-18.1.8
        + llvm-18.0.0-4182046534deb851753f0d962146e5176f648893
    • The environments do not match:
        nativeBuildInputs=''
        /nix/store/0vnarm4qjnj16dr3zj9kwq6bn79c0icn-cmake-3.31.7 /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6 /nix/store/cradpkmjd4jn4k97hvmdk0ygqwr1iyyy-llvm-18.1.8-dev/nix/store/jfndz5rdxal60zqyj7bzbhysgfmnpm76-llvm-18.0.0-4182046534deb851753f0d962146e5176f648893-dev /nix/store/nrq9nb3zpnc70wjqwkkf3bq9g261l4ak-ninja-1.13.1
    ''
  • The environments do not match:
      paths=''
      /nix/store/0xn5180vbjckvhcrfjvv9xxsln79mhkj-clang-rocm-18.0.0-4182046534deb851753f0d962146e5176f648893 /nix/store/mxyjm6i7apapdaq2kgv2yrjc8xjl2akg-clang-rocm-18.0.0-4182046534deb851753f0d962146e5176f648893-lib /nix/store/05f38ps6s5m2819pcsmcny5qq8n5ywg6-clang-rocm-18.0.0-4182046534deb851753f0d962146e5176f648893-dev /nix/store/v7w64g7jx8g4k9gkqy2a78c7rj53z6ik-llvm-binutils-wrapper-18.0.0-4182046534deb851753f0d962146e5176f648893 /nix/store/jhv86gk3lw5x4ciddrgysf11718hn6kl-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893/nix/store/jd2dr6h28amccdg4iw4j6ap1fjm401kd-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893 /nix/store/701nsq8pzpp2vr7gck27lm8rrgy34zjs-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893-dev/nix/store/dyndnklzgqqvjr30ry86sjvshyba34bg-compiler-rt-libc-18.0.0-4182046534deb851753f0d962146e5176f648893-dev /nix/store/vynl8vnawbccmg32r3ramhxq1spvlk6f-gcc-include /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66 /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev /nix/store/9ly5qx1lbj0q1rcsf1dc0m9n3db6ii60-glibc-2.40-66-dev
  ''
```
