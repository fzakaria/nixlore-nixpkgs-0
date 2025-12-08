From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nomad: init at 2025.11.2
Date: Mon, 08 Dec 2025 16:17:39 +0000
Message-ID: <469029.c3627795041@nixpkgs.nixlore.dev>
In-Reply-To: <469029@nixpkgs.nixlore.dev>
References: <469029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469029#issuecomment-3627795041
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails with

```
       > error[E0308]: mismatched types
       >    --> crates/collab/src/join.rs:301:5
       >     |
       > 301 | /     ctx.spawn_background(async move {
       > 302 | |         if let Some(node) = fs
       > 303 | |             .node_at_path(&root_path)
       > 304 | |             .await
       > ...   |
       > 329 | |         Ok((project_root, stream_builder, node_id_maps))
       > 330 | |     })
       >     | |______^ one type is more general than the other
       >     |
       >     = note: expected reference `&_`
       >                found reference `&_`
       > note: the lifetime requirement is introduced here
       >    --> /build/source/crates/editor/src/context/context.rs:205:23
       >     |
       > 205 |         Fut: Future + Send + 'static,
       >     |                       ^^^^
       >
       > For more information about this error, try `rustc --explain E0308`.
       > error: could not compile `collab` (lib) due to 1 previous error
```

I believe this is something that relies on rust nightly and can't be fixed by setting `RUSTC_BOOTSTRAP = 1`.
So we may have to wait for the fix for this to land in stable rust...
