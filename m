From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel 6.12: Recent regression screen freezes
Date: Mon, 29 Sep 2025 23:16:52 +0000
Message-ID: <441192.c3349358072@nixpkgs.nixlore.dev>
In-Reply-To: <441192@nixpkgs.nixlore.dev>
References: <441192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441192#issuecomment-3349358072
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully bisected the regression. This commit causes the bug:
```
~/linux-stable $ git bisect bad       
3c778a98bee16b4c7ba364a0101ee3c399a95b85 is the first bad commit
commit 3c778a98bee16b4c7ba364a0101ee3c399a95b85 (HEAD)
Author: Imre Deak <imre.deak@intel.com>
Date:   Sat Aug 23 09:02:13 2025 -0400

    drm/dp: Change AUX DPCD probe address from DPCD_REV to LANE0_1_STATUS
    
    [ Upstream commit a40c5d727b8111b5db424a1e43e14a1dcce1e77f ]
    
    Reading DPCD registers has side-effects in general. In particular
    accessing registers outside of the link training register range
    (0x102-0x106, 0x202-0x207, 0x200c-0x200f, 0x2216) is explicitly
    forbidden by the DP v2.1 Standard, see
    
    3.6.5.1 DPTX AUX Transaction Handling Mandates
    3.6.7.4 128b/132b DP Link Layer LTTPR Link Training Mandates
    
    Based on my tests, accessing the DPCD_REV register during the link
    training of an UHBR TBT DP tunnel sink leads to link training failures.
    
    Solve the above by using the DP_LANE0_1_STATUS (0x202) register for the
    DPCD register access quirk.
    
    Cc: <stable@vger.kernel.org>
    Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
    Cc: Jani Nikula <jani.nikula@linux.intel.com>
    Acked-by: Jani Nikula <jani.nikula@intel.com>
    Signed-off-by: Imre Deak <imre.deak@intel.com>
    Link: https://lore.kernel.org/r/20250605082850.65136-2-imre.deak@intel.com
    Signed-off-by: Sasha Levin <sashal@kernel.org>
    Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 drivers/gpu/drm/display/drm_dp_helper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```
