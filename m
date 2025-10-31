From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.bitsandbytes
Date: Fri, 31 Oct 2025 12:52:48 +0000
Message-ID: <456713.c3472973619@nixpkgs.nixlore.dev>
In-Reply-To: <456713@nixpkgs.nixlore.dev>
References: <456713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456713#issuecomment-3472973619
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My new and improved `git bisect run` script thanks to `man git-bisect`, https://git-scm.com/docs/git-bisect-lk2009 (and Claude):
```bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p bc

# Trap to handle Ctrl+C immediately
trap 'echo -e "\033[33m⊘ Interrupted by user\033[0m"; exit 1' INT TERM

COMMIT=$(git rev-parse HEAD)
SHORT_COMMIT=$(git rev-parse --short HEAD)
echo "Testing commit: $SHORT_COMMIT (full: $COMMIT)"

# Start timing
START_TIME=$(date +%s.%N)

# Run build, stream output, and check for error in real-time
# --foreground ensures signals (like Ctrl+C) are properly forwarded
if timeout --foreground 30 nix-build --pure \
    --arg config '{ allowUnfree = true; cudaSupport = true; }' \
    --attr python313Packages.bitsandbytes \
    --builders '' \
    --cores 1 \
    2>&1 | tee /dev/stderr | grep -qm1 "fatal error: cublasLt.h: No such file or directory"
then
    # grep found the error - calculate elapsed time
    END_TIME=$(date +%s.%N)
    ELAPSED=$(echo "$END_TIME - $START_TIME" | bc)

    echo -e "\033[31m✗ Build failed with cublasLt.h error at $COMMIT (BAD)\033[0m"
    echo -e "\033[90m⏱  Time to error detection: ${ELAPSED}s\033[0m"
    exit 1
fi

BUILD_STATUS=${PIPESTATUS[0]}

# Check if interrupted by user (SIGINT can be 130 or 143/SIGTERM with --foreground)
if [ $BUILD_STATUS -eq 130 ] || [ $BUILD_STATUS -eq 143 ]; then
    echo -e "\033[33m⊘ Interrupted by user\033[0m"
    exit 1
fi

# Check if timeout occurred
if [ $BUILD_STATUS -eq 124 ]; then
    echo -e "\033[33m⊘ Build timed out at $COMMIT - skipping\033[0m"
    exit 125
fi

# Build succeeded
if [ $BUILD_STATUS -eq 0 ]; then
    echo -e "\033[32m✓ Build succeeded at $COMMIT\033[0m"
    exit 0
fi
```

After some time...
```console
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
```
09ea5703ac5ec12ea0a49d2280350d3edb3fd948
20f3fc3cfd72bb9350a208b458a161ed47706ae3
9602bfe0a049f7bbce407cbab98dcbaf9dbb69c7
75d424e1c845044b261784fdb98604e78489234e
909949ced661063141c694797c04d0074fdf4c8d
d21cad3bb1841daec382a99d984d052aac2cb922
d637c4036495e2fc0e158614658f690ad183ff46
5b43c7a49778f0552e78c4fca0cf440f96ea9ec5
adcfdf7eafd5267403c1fbe9f17f3df2c43f0f9b
02b3f483fd60f8e0af1db1122236df4c9ccef8e3
3c216c9ed20938a6c04d2c511f3454b429e11eed
26ad532defd88e41559e1ee22545ff07eeee0236
4d392118ea7e00abe19993f7a2e95843f125db74
4252ef54c239301e49c8d4cf8c002a1074d6a61d
c6015a146b3bd48069de6a528868498ca0295098
9c5a55ebe15f497e96bfa18a21e0fdd27e9c8f43
b854a35c62fd8e54a4a9619970a42a196ddcbf64
af82ffccb217536e62d4bc64c91b76a262f1d359
c71700689bd11e2b08af1b1563d180e1070c318e
3c604b19ef5dc8d61d96484f45f28f607508fc77
ef442c3958be37c09403f095886ff145788fa521
43c7b5e291f0f938a840953928236cface9fc664
7c69a31d57f9397bc0faf6e9465fecba396f94be
2ee10f484a1f201a05fdc548f5b960da4e7b2ae0
66bde7d578380128d1b0f9a18aca5d1096a417b4
1b88b73416fc85809db623fa59e18136143e1949
e8587dbe95cffbc0bab696caaac4a7519a3a7f41
e3adc1f6feb35f5cb85f4152dd3f8e3c0e8be16b
fb03f6ad14f97ea094f9a978397c23bb31ad6fe6
3a57a460b3dbe011f18109e7f6a70a206219d309
71228337e5da42af00d5fda8f991a79ff9e46261
858797b6ac6f1c9a8f69c517ae2939834a2acf03
d027f0a54379aa50e1af990711d9a8637cca678c
072d508a71dcc4ca4b79edb54f2f8b8650d4e9c8
1fceb96ffabc6477d86989160c9bd80e60386402
48eda7fc1f74ec94ac3cd6a773f233909e48fcc5
c8a22940c7289223e7292e537274077afded3896
016004a37bb784a418a57ac8cc9cd358340630d2
9c1181a75e798f46197fa47ce2b436fde4417485
53f599e35cf0d9cd0aba461b243021ddce78418c
6abb73f11564ab7f33d264d243dd54b5239445ea
3b17f672d26d9b28e08c992ba259af322ab25b24
df2b636a0f9bd60768c3c55276d97f020f53a75a
0fc63e4b7cf7d359c136e8d4cbee18e87de2b373
36a8a15416e918d8bee6a963c622a5b7dfc38a9a
c1c2dd27b922035e6cc0198453dd44c3fe976a99
f18468faf3d8e4f720155c849a74af39c9ad4a8a
12ad2459b1d2adb456adecacb72844961187280e
d6b2dbb9b057120dd1fe406c4654ad4efc97b71d
04cfbd0435af59dc2321b5f727407358ae54240d
51df369461246392638e74eaec3925a089e06def
4cbdd81a5fc0e9cf9510d75a079d813d7b670f6d
7d7182b1fb3378ab8e57187c7a88687d9163f44f
0d87dea8f24410e72c74226b5ad6544d87b5eb3b
a43503a1aca8bac06ee841f746561953e34a0a47
3728d487af5c521a99225cefef9ffa63e333dda5
f3ceb798536023105280e51bf710c4666798bc0d
169851269bafa5be4f1d248485bb3097e7f943f2
a094eed596891f4feba0e2b15628ca6abd3a3c77
a42e4a5254bf2de2b2101a881fa5f3d40f4b2b3f
d1f4bcd03f899dd57ed7636720d358c17addcf1f
04512dc6909d96297b01da5c923b2101cad49710
31dc7efe56b49655d4d25b7fff3ab314ed82886b
68aefe6693d4b4f00323ccc8b1dd9a1cddeca6eb
cd53001dd5e68cbaff2a561ad202299c21a3044b
4d389fba1f05fed5c7f8d6fe52563617d53bbcd0
ebd2e2aa9cabfd09e1ad2e9429815d0639d2472b
29ce0536172258b788030698d1b9f06736fbf23e
88ea56107fd3f5e1e43c140b2a0f00f50e0c1485
3ad342b28e77b93e768c1be116723ace1ce9d70b
8d50fc5800a929addc033e9b117cc794d42267c2
2811ae30af1d3ed1566f804a6fe0c18be7eae269
5d39671a430bb92e62c612433c09ecdfdea44051
bd217ed50dc6775ee47a4cffe103d5e9c2f359cd
e0f1a5321e15d010368b4237e74e020840942dd7
c11ffb0642c1157dde12cc388ff9cd0b5c6368b5
d2367f07180c54834b749a48e6dc797c8e0735c3
16b39269d8e0d47ae8a6da6bebc0e1d15d539be5
ba2fa45461119d315485329b1aba165a2a39efdf
4f81b9b642e5ebdef6514c26b65c1f5f3f414e5a
c3885292d0176ea32056a176b6faf02c2ea8aba9
2e0c9f61315c03889e8222f96bcb05a686d988cd
65850592530a3924a6ba3f3e4bfab6ed95753aea
14ce577fdd237cc2621d21034da91ee0f6e5a2da
6f0ca9e8afd4924db9faa073f497c31e5ea9d06d
763abd9405bbc1460492433511c83fe21ad5c971
b0f246bcbd7c155220beba3df5a634ccaabcefba
5dcd809d755efb71cfe6f83b4e1c1fc008974d9e
c331103437d18a403886cc7b563c312b170b9ee6
29d82a12fb29be775e1487f2008af5fac76c449d
db1b553ef953c347cb71cfc26742aebfd116f627
b90b6cd4ee1300b14f18b3bf2e4bd7e882746507
f5deefd4631e6062a2b84c62f1eb6d0c1a8e4ccf
218fe975b3b36e992acc38e7431801dd0e2b1572
494a8d96a84eab7f3e1a249b2455c6d5a123d158
8af89d087539c7e161df2f14ecfdb76f4cf66241

All from https://github.com/NixOS/nixpkgs/pull/437723

Happy Halloween
